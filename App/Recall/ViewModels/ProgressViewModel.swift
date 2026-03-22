import SwiftUI
import SwiftData
import Observation

@Observable
@MainActor
final class ProgressViewModel {
    var topics: [Topic] = []
    var totalAnswered: Int = 0
    var totalCorrect: Int = 0
    var bestStreak: Int = 0

    func load(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<Topic>(sortBy: [SortDescriptor(\.sortOrder)])
        topics = (try? modelContext.fetch(descriptor)) ?? []

        totalAnswered = topics.compactMap(\.progress?.totalAnswered).reduce(0, +)
        totalCorrect = topics.compactMap(\.progress?.totalCorrect).reduce(0, +)
        bestStreak = topics.compactMap(\.progress?.bestStreak).max() ?? 0
    }

    var overallAccuracy: Double {
        totalAnswered == 0 ? 0 : Double(totalCorrect) / Double(totalAnswered)
    }
}
