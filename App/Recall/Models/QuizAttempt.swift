import SwiftData
import Foundation

@Model
final class QuizAttempt {
    @Attribute(.unique) var id: UUID
    var topicId: UUID
    var startedAt: Date
    var completedAt: Date?
    var totalQuestions: Int
    var correctCount: Int
    var mode: String

    @Relationship(deleteRule: .cascade, inverse: \QuizAnswer.attempt)
    var answers: [QuizAnswer] = []

    init(id: UUID = UUID(), topicId: UUID, totalQuestions: Int, mode: String = "practice") {
        self.id = id
        self.topicId = topicId
        self.startedAt = Date()
        self.totalQuestions = totalQuestions
        self.correctCount = 0
        self.mode = mode
    }
}
