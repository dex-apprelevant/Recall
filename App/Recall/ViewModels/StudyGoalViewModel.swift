import SwiftUI
import SwiftData

@Observable
@MainActor
final class StudyGoalViewModel {
    var activeGoal: StudyGoal?
    var currentProgress: Int = 0
    var progressFraction: Double = 0
    var isGoalMet: Bool = false

    func load(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<StudyGoal>(
            predicate: #Predicate { $0.isActive }
        )
        activeGoal = try? modelContext.fetch(descriptor).first

        guard let goal = activeGoal else {
            currentProgress = 0
            progressFraction = 0
            isGoalMet = false
            return
        }

        let periodStart = periodStartDate(for: goal.goalPeriod)

        switch goal.goalType {
        case .questions:
            currentProgress = questionsAnswered(since: periodStart, in: modelContext)
        case .time:
            currentProgress = minutesStudied(since: periodStart, in: modelContext)
        }

        progressFraction = goal.target > 0 ? min(Double(currentProgress) / Double(goal.target), 1.0) : 0
        isGoalMet = currentProgress >= goal.target
    }

    func saveGoal(type: StudyGoal.GoalType, target: Int, period: StudyGoal.Period, modelContext: ModelContext) {
        let descriptor = FetchDescriptor<StudyGoal>(
            predicate: #Predicate { $0.isActive }
        )
        if let existing = try? modelContext.fetch(descriptor) {
            for goal in existing {
                goal.isActive = false
            }
        }

        let goal = StudyGoal(type: type.rawValue, target: target, period: period.rawValue)
        modelContext.insert(goal)

        load(modelContext: modelContext)
    }

    func removeGoal(modelContext: ModelContext) {
        guard let goal = activeGoal else { return }
        goal.isActive = false
        activeGoal = nil
        currentProgress = 0
        progressFraction = 0
        isGoalMet = false
    }

    private func periodStartDate(for period: StudyGoal.Period) -> Date {
        let calendar = Calendar.current
        switch period {
        case .daily:
            return calendar.startOfDay(for: Date())
        case .weekly:
            return calendar.dateInterval(of: .weekOfYear, for: Date())?.start ?? calendar.startOfDay(for: Date())
        }
    }

    private func questionsAnswered(since date: Date, in modelContext: ModelContext) -> Int {
        let descriptor = FetchDescriptor<QuizAnswer>(
            predicate: #Predicate { $0.answeredAt >= date }
        )
        return (try? modelContext.fetchCount(descriptor)) ?? 0
    }

    private func minutesStudied(since date: Date, in modelContext: ModelContext) -> Int {
        let descriptor = FetchDescriptor<QuizAttempt>(
            predicate: #Predicate { attempt in
                attempt.startedAt >= date && attempt.completedAt != nil
            }
        )
        guard let attempts = try? modelContext.fetch(descriptor) else { return 0 }

        let totalSeconds = attempts.reduce(0.0) { sum, attempt in
            guard let completed = attempt.completedAt else { return sum }
            return sum + completed.timeIntervalSince(attempt.startedAt)
        }
        return Int(totalSeconds / 60)
    }
}
