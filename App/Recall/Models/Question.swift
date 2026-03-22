import SwiftData
import Foundation

@Model
final class Question {
    @Attribute(.unique) var id: UUID
    var text: String
    var choices: [String]
    var correctIndex: Int
    var explanation: String?
    var chapter: String?
    var difficulty: Int
    var topic: Topic?

    // Spaced repetition fields
    var easeFactor: Double
    var interval: Int
    var nextReviewDate: Date?
    var repetitionCount: Int
    var lastAnsweredAt: Date?

    init(
        id: UUID = UUID(),
        text: String,
        choices: [String],
        correctIndex: Int,
        explanation: String? = nil,
        chapter: String? = nil,
        difficulty: Int = 1
    ) {
        self.id = id
        self.text = text
        self.choices = choices
        self.correctIndex = correctIndex
        self.explanation = explanation
        self.chapter = chapter
        self.difficulty = difficulty
        self.easeFactor = 2.5
        self.interval = 0
        self.repetitionCount = 0
    }
}
