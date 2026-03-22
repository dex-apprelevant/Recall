import SwiftUI
import SwiftData
import Observation

@Observable
@MainActor
final class TopicListViewModel {
    var topics: [Topic] = []

    func loadTopics(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<Topic>(sortBy: [SortDescriptor(\.sortOrder)])
        topics = (try? modelContext.fetch(descriptor)) ?? []
    }
}
