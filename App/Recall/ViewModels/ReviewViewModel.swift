import SwiftUI
import SwiftData
import Observation

@Observable
@MainActor
final class ReviewViewModel {
    var dueQuestions: [Question] = []
    var topicsWithDue: [(topic: Topic, count: Int)] = []

    func loadDueQuestions(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<Topic>(sortBy: [SortDescriptor(\.sortOrder)])
        let topics = (try? modelContext.fetch(descriptor)) ?? []

        var allDue: [Question] = []
        var topicCounts: [(topic: Topic, count: Int)] = []

        for topic in topics {
            let due = QuizEngine.questionsForReview(from: topic.questions)
            if !due.isEmpty {
                topicCounts.append((topic: topic, count: due.count))
                allDue.append(contentsOf: due)
            }
        }

        dueQuestions = allDue
        topicsWithDue = topicCounts
    }
}
