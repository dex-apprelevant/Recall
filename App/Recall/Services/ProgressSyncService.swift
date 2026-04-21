import SwiftData
import Foundation

struct ProgressSyncService {
    @MainActor
    static func syncAll(modelContext: ModelContext) {
        let topicDescriptor = FetchDescriptor<Topic>(sortBy: [SortDescriptor(\.sortOrder)])
        guard let topics = try? modelContext.fetch(topicDescriptor) else { return }
        sync(topics: topics, modelContext: modelContext)
    }

    @MainActor
    static func sync(topics: [Topic], modelContext: ModelContext) {
        let answerDescriptor = FetchDescriptor<QuizAnswer>()
        guard let answers = try? modelContext.fetch(answerDescriptor) else { return }

        var didChange = false
        for topic in topics {
            didChange = sync(topic: topic, answers: answers) || didChange
        }

        if didChange {
            try? modelContext.save()
        }
    }

    @MainActor
    static func sync(topic: Topic, modelContext: ModelContext) {
        let answerDescriptor = FetchDescriptor<QuizAnswer>()
        guard let answers = try? modelContext.fetch(answerDescriptor) else { return }

        if sync(topic: topic, answers: answers) {
            try? modelContext.save()
        }
    }

    private static func sync(topic: Topic, answers: [QuizAnswer]) -> Bool {
        guard let progress = topic.progress else { return false }

        let answeredQuestionIDs = Set(topic.questions.map(\.id))
        let uniqueCount = answers.reduce(into: Set<UUID>()) { ids, answer in
            if answeredQuestionIDs.contains(answer.questionId) {
                ids.insert(answer.questionId)
            }
        }.count
        let totalAttempts = answers.reduce(into: 0) { count, answer in
            if answeredQuestionIDs.contains(answer.questionId) {
                count += 1
            }
        }

        var didChange = false

        if progress.uniqueAnsweredCount != uniqueCount {
            progress.uniqueAnsweredCount = uniqueCount
            didChange = true
        }

        if progress.totalAnswered != totalAttempts {
            progress.totalAnswered = totalAttempts
            didChange = true
        }

        return didChange
    }
}
