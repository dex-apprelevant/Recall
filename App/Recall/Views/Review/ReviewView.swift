import SwiftUI
import SwiftData

struct ReviewView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ReviewViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.dueQuestions.isEmpty {
                    ContentUnavailableView(
                        "All caught up",
                        systemImage: "checkmark.circle",
                        description: Text("No questions due for review. Keep studying to build your review queue.")
                    )
                } else {
                    ScrollView {
                        VStack(spacing: Theme.Spacing.md) {
                            HStack {
                                VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                                    Text("\(viewModel.dueQuestions.count)")
                                        .font(Theme.Typography.statValue)
                                    Text("questions due")
                                        .font(Theme.Typography.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                            }
                            .padding(Theme.Spacing.md)
                            .background(Theme.Colors.cardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))

                            ForEach(viewModel.topicsWithDue, id: \.topic.id) { item in
                                NavigationLink {
                                    QuizView(
                                        topic: item.topic,
                                        mode: .review,
                                        questions: QuizEngine.questionsForReview(from: item.topic.questions)
                                    )
                                } label: {
                                    HStack {
                                        Image(systemName: item.topic.icon)
                                            .foregroundStyle(Theme.Colors.accent)
                                        Text(item.topic.name)
                                            .foregroundStyle(.primary)
                                        Spacer()
                                        Text("\(item.count) due")
                                            .font(Theme.Typography.caption)
                                            .foregroundStyle(.secondary)
                                        Image(systemName: "chevron.right")
                                            .font(.caption)
                                            .foregroundStyle(.tertiary)
                                    }
                                    .padding(Theme.Spacing.md)
                                    .background(Theme.Colors.cardBackground)
                                    .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                                }
                            }
                        }
                        .padding(Theme.Spacing.md)
                    }
                    .background(Theme.Colors.subtleBackground)
                }
            }
            .navigationTitle("Review")
            .onAppear {
                viewModel.loadDueQuestions(modelContext: modelContext)
            }
        }
    }
}
