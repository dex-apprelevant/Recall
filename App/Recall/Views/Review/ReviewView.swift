import SwiftUI
import SwiftData

struct ReviewView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ReviewViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.dueQuestions.isEmpty {
                    VStack(spacing: Theme.Spacing.md) {
                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 48))
                            .foregroundStyle(Theme.Colors.correct)
                        Text("All caught up")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(Theme.Colors.textPrimary)
                        Text("No questions due for review.\nKeep studying to build your review queue.")
                            .font(.subheadline)
                            .foregroundStyle(Theme.Colors.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Theme.Colors.background)
                } else {
                    ScrollView {
                        VStack(spacing: Theme.Spacing.md) {
                            HStack {
                                VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                                    Text("\(viewModel.dueQuestions.count)")
                                        .font(Theme.Typography.statValue)
                                        .foregroundStyle(Theme.Colors.accent)
                                    Text("questions due")
                                        .font(Theme.Typography.caption)
                                        .foregroundStyle(Theme.Colors.textSecondary)
                                }
                                Spacer()
                            }
                            .padding(Theme.Spacing.md)
                            .background(Theme.Colors.cardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                            .cardShadow()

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
                                            .foregroundStyle(Theme.Colors.textPrimary)
                                        Spacer()
                                        Text("\(item.count) due")
                                            .font(Theme.Typography.caption)
                                            .foregroundStyle(Theme.Colors.textSecondary)
                                        Image(systemName: "chevron.right")
                                            .font(.caption)
                                            .foregroundStyle(Theme.Colors.textSecondary.opacity(0.5))
                                    }
                                    .padding(Theme.Spacing.md)
                                    .background(Theme.Colors.cardBackground)
                                    .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                                    .cardShadow()
                                }
                            }
                        }
                        .padding(Theme.Spacing.md)
                    }
                    .background(Theme.Colors.background)
                }
            }
            .navigationTitle("Review")
            .onAppear {
                viewModel.loadDueQuestions(modelContext: modelContext)
            }
        }
    }
}
