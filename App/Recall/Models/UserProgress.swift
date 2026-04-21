import SwiftData
import Foundation

@Model
final class UserProgress {
    @Attribute(.unique) var id: UUID
    var topic: Topic?
    var uniqueAnsweredCount: Int = 0
    var totalAnswered: Int
    var totalCorrect: Int
    var currentStreak: Int
    var bestStreak: Int
    var lastStudiedAt: Date?
    var masteredCount: Int

    var accuracy: Double {
        totalAnswered == 0 ? 0 : Double(totalCorrect) / Double(totalAnswered)
    }

    init(id: UUID = UUID()) {
        self.id = id
        self.uniqueAnsweredCount = 0
        self.totalAnswered = 0
        self.totalCorrect = 0
        self.currentStreak = 0
        self.bestStreak = 0
        self.masteredCount = 0
    }
}
