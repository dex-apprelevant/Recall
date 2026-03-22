import SwiftData
import Foundation

@Model
final class Topic {
    @Attribute(.unique) var id: UUID
    var name: String
    var icon: String
    var sortOrder: Int
    var bundleKey: String?
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \Question.topic)
    var questions: [Question] = []

    @Relationship(deleteRule: .cascade, inverse: \UserProgress.topic)
    var progress: UserProgress?

    init(id: UUID = UUID(), name: String, icon: String, sortOrder: Int = 0, bundleKey: String? = nil) {
        self.id = id
        self.name = name
        self.icon = icon
        self.sortOrder = sortOrder
        self.bundleKey = bundleKey
        self.createdAt = Date()
    }
}
