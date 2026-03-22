import SwiftUI
import SwiftData

struct ProgressOverviewView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ProgressViewModel()
    @State private var goalViewModel = StudyGoalViewModel()
    @State private var showingGoalSheet = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.Spacing.md) {
                    if let goal = goalViewModel.activeGoal {
                        StudyGoalCard(
                            goal: goal,
                            progress: goalViewModel.currentProgress,
                            fraction: goalViewModel.progressFraction,
                            isMet: goalViewModel.isGoalMet,
                            onEdit: { showingGoalSheet = true }
                        )
                    } else {
                        StudyGoalPromptCard(onTap: { showingGoalSheet = true })
                    }

                    HStack(spacing: Theme.Spacing.sm) {
                        StatCard(
                            value: "\(viewModel.totalAnswered)",
                            label: "Answered",
                            icon: "questionmark.circle"
                        )
                        StatCard(
                            value: "\(Int(viewModel.overallAccuracy * 100))%",
                            label: "Accuracy",
                            icon: "target"
                        )
                        StatCard(
                            value: "\(viewModel.bestStreak)",
                            label: "Best Streak",
                            icon: "flame"
                        )
                    }

                    ForEach(viewModel.topics, id: \.id) { topic in
                        TopicProgressCard(topic: topic)
                    }
                }
                .padding(Theme.Spacing.md)
            }
            .background(Theme.Colors.background)
            .navigationTitle("Progress")
            .onAppear {
                viewModel.load(modelContext: modelContext)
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

private struct StatCard: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(spacing: Theme.Spacing.xs) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(Theme.Colors.accent)
            Text(value)
                .font(Theme.Typography.statValue)
                .foregroundStyle(Theme.Colors.textPrimary)
            Text(label)
                .font(Theme.Typography.statLabel)
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
        .cardShadow()
    }
}
