import SwiftData
import Foundation

@Model
final class QuizAnswer {
    @Attribute(.unique) var id: UUID
    var questionId: UUID
    var selectedIndex: Int
    var isCorrect: Bool
    var answeredAt: Date
    var attempt: QuizAttempt?

    init(id: UUID = UUID(), questionId: UUID, selectedIndex: Int, isCorrect: Bool) {
        self.id = id
        self.questionId = questionId
        self.selectedIndex = selectedIndex
        self.isCorrect = isCorrect
        self.answeredAt = Date()
    }
}
