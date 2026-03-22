import SwiftUI
import SwiftData

struct TopicListView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = TopicListViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: Theme.Spacing.sm) {
                    ForEach(viewModel.topics, id: \.id) { topic in
                        NavigationLink(value: topic) {
                            TopicCard(topic: topic)
                        }
                    }
                }
                .padding(Theme.Spacing.md)
            }
            .background(Theme.Colors.subtleBackground)
            .navigationTitle("Study")
            .navigationDestination(for: Topic.self) { topic in
                TopicDetailView(topic: topic)
            }
            .onAppear {
                viewModel.loadTopics(modelContext: modelContext)
            }
        }
    }
}
