import SwiftUI
import SwiftData
import Observation

@Observable
@MainActor
final class ReviewViewModel {
    var dueQuestions: [Question] = []
    var topicsWithDue: [(topic: Topic, count: Int)] = []
    var frequentlyWrong: [QuizEngine.FrequentlyWrong] = []

    func loadDueQuestions(modelContext: ModelContext) {
        let topicDescriptor = FetchDescriptor<Topic>(sortBy: [SortDescriptor(\.sortOrder)])
        let topics = (try? modelContext.fetch(topicDescriptor)) ?? []

        var allDue: [Question] = []
        var topicCounts: [(topic: Topic, count: Int)] = []
        var allQuestions: [Question] = []

        for topic in topics {
            let due = QuizEngine.questionsForReview(from: topic.questions)
            if !due.isEmpty {
                topicCounts.append((topic: topic, count: due.count))
                allDue.append(contentsOf: due)
            }
            allQuestions.append(contentsOf: topic.questions)
        }

        dueQuestions = allDue
        topicsWithDue = topicCounts

        let answerDescriptor = FetchDescriptor<QuizAnswer>()
        let answers = (try? modelContext.fetch(answerDescriptor)) ?? []
        frequentlyWrong = QuizEngine.frequentlyWrongQuestions(answers: answers, questions: allQuestions)
    }
}
