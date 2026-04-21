import SwiftUI
import SwiftData
import Observation

@Observable
@MainActor
final class ProgressViewModel {
    var topics: [Topic] = []
    var totalAnswered: Int = 0
    var totalAttempts: Int = 0
    var totalCorrect: Int = 0
    var bestStreak: Int = 0

    func load(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<Topic>(sortBy: [SortDescriptor(\.sortOrder)])
        topics = (try? modelContext.fetch(descriptor)) ?? []

        ProgressSyncService.sync(topics: topics, modelContext: modelContext)

        totalAnswered = topics.compactMap(\.progress?.uniqueAnsweredCount).reduce(0, +)
        totalAttempts = topics.compactMap(\.progress?.totalAnswered).reduce(0, +)
        totalCorrect = topics.compactMap(\.progress?.totalCorrect).reduce(0, +)
        bestStreak = topics.compactMap(\.progress?.bestStreak).max() ?? 0
    }

    var overallAccuracy: Double {
        totalAttempts == 0 ? 0 : Double(totalCorrect) / Double(totalAttempts)
    }
}
