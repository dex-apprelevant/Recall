import SwiftUI
import SwiftData

struct TopicDetailView: View {
    @Environment(\.modelContext) private var modelContext
    let topic: Topic

    var dueForReview: Int {
        QuizEngine.questionsForReview(from: topic.questions).count
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.lg) {
                // Stats header
                HStack(spacing: Theme.Spacing.lg) {
                    if let progress = topic.progress, progress.totalAnswered > 0 {
                        ProgressRing(
                            progress: progress.accuracy,
                            lineWidth: 6,
                            size: 72,
                            color: progress.accuracy >= 0.75 ? Theme.Colors.correct : Theme.Colors.accent
                        )

                        VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                            StatRow(label: "Answered", value: "\(progress.totalAnswered)")
                            StatRow(label: "Mastered", value: "\(progress.masteredCount)")
                            StatRow(label: "Best streak", value: "\(progress.bestStreak)")
                        }
                    } else {
                        VStack(spacing: Theme.Spacing.sm) {
                            Image(systemName: topic.icon)
                                .font(.system(size: 40))
                                .foregroundStyle(Theme.Colors.accent)
                            Text("\(topic.questions.count) questions")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(Theme.Spacing.lg)
                .background(Theme.Colors.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.lg))

                // Quiz modes
                VStack(spacing: Theme.Spacing.sm) {
                    NavigationLink {
                        QuizView(
                            topic: topic,
                            mode: .practice,
                            questions: QuizEngine.questionsForPractice(from: topic.questions)
                        )
                    } label: {
                        QuizModeRow(
                            icon: "play.circle.fill",
                            title: "Practice",
                            subtitle: "10 random questions",
                            color: Theme.Colors.accent
                        )
                    }

                    if dueForReview > 0 {
                        NavigationLink {
                            QuizView(
                                topic: topic,
                                mode: .review,
                                questions: QuizEngine.questionsForReview(from: topic.questions)
                            )
                        } label: {
                            QuizModeRow(
                                icon: "arrow.counterclockwise.circle.fill",
                                title: "Review",
                                subtitle: "\(dueForReview) questions due",
                                color: Theme.Colors.streakGold
                            )
                        }
                    }

                    NavigationLink {
                        QuizView(
                            topic: topic,
                            mode: .exam,
                            questions: QuizEngine.questionsForExam(from: topic.questions)
                        )
                    } label: {
                        QuizModeRow(
                            icon: "doc.text.fill",
                            title: "Exam",
                            subtitle: "All \(topic.questions.count) questions",
                            color: Theme.Colors.correct
                        )
                    }
                }
            }
            .padding(Theme.Spacing.md)
        }
        .background(Theme.Colors.subtleBackground)
        .navigationTitle(topic.name)
        .navigationBarTitleDisplayMode(.large)
    }
}

private struct StatRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(Theme.Typography.caption)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.subheadline.weight(.semibold))
        }
    }
}

private struct QuizModeRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(subtitle)
                    .font(Theme.Typography.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
    }
}
