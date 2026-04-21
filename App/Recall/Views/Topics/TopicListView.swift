import SwiftUI
import SwiftData

struct TopicListView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = TopicListViewModel()
    @State private var goalViewModel = StudyGoalViewModel()
    @State private var showingGoalSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                AppHeader()

                if let goal = goalViewModel.activeGoal {
                    StudyGoalBanner(
                        goal: goal,
                        progress: goalViewModel.currentProgress,
                        fraction: goalViewModel.progressFraction,
                        isMet: goalViewModel.isGoalMet,
                        onTap: { showingGoalSheet = true }
                    )
                    .padding(.horizontal, Theme.Spacing.md)
                    .padding(.bottom, Theme.Spacing.sm)
                }

                LazyVStack(spacing: Theme.Spacing.sm) {
                    ForEach(viewModel.topics, id: \.id) { topic in
                        NavigationLink(value: topic) {
                            TopicCard(topic: topic)
                        }
                    }
                }
                .padding(Theme.Spacing.md)
            }
            .background(Theme.Colors.background)
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: Topic.self) { topic in
                TopicDetailView(topic: topic)
            }
            .onAppear {
                viewModel.loadTopics(modelContext: modelContext)
                goalViewModel.load(modelContext: modelContext)
            }
            .sheet(isPresented: $showingGoalSheet) {
                StudyGoalSheet(viewModel: goalViewModel)
            }
            .onChange(of: showingGoalSheet) { _, showing in
                if !showing {
                    goalViewModel.load(modelContext: modelContext)
                }
            }
        }
    }
}
