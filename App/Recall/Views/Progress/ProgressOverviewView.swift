import SwiftUI
import SwiftData

struct ProgressOverviewView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ProgressViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.Spacing.md) {
                    HStack(spacing: Theme.Spacing.lg) {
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
            .background(Theme.Colors.subtleBackground)
            .navigationTitle("Progress")
            .onAppear {
                viewModel.load(modelContext: modelContext)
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
            Text(label)
                .font(Theme.Typography.statLabel)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
    }
}
