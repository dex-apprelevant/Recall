import SwiftUI
import SwiftData

struct TopicDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    let topic: Topic

    var dueForReview: Int {
        QuizEngine.questionsForReview(from: topic.questions).count
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.lg) {
                // Logo and topic title
                VStack(spacing: Theme.Spacing.sm) {
                    Image("Logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 64, height: 64)

                    Text(topic.name)
                        .font(.title2.weight(.bold))
                        .foregroundStyle(Theme.Colors.textPrimary)
                        .multilineTextAlignment(.center)
                }

                // Stats header
                HStack(spacing: Theme.Spacing.lg) {
                    if let progress = topic.progress, progress.uniqueAnsweredCount > 0 {
                        ProgressRing(
                            progress: progress.accuracy,
                            lineWidth: 6,
                            size: 72,
                            color: progress.accuracy >= 0.75 ? Theme.Colors.correct : Theme.Colors.accent
                        )

                        VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                            StatRow(label: "Answered", value: "\(progress.uniqueAnsweredCount)")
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
                                .foregroundStyle(Theme.Colors.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
                .padding(Theme.Spacing.lg)
                .background(Theme.Colors.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.lg))
                .cardShadow()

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
                            subtitle: "\(QuizEngine.examQuestionCount) questions · pass at \(QuizEngine.examPassingScore)",
                            color: Theme.Colors.correct
                        )
                    }
                }
            }
            .padding(Theme.Spacing.md)
        }
        .background(Theme.Colors.background)
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top) {
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Theme.Colors.accent)
                        .frame(width: 40, height: 40)
                        .background(Theme.Colors.cardBackground)
                        .clipShape(Circle())
                }
                Spacer()
            }
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.top, Theme.Spacing.xs)
        }
    }
}

private struct StatRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)
            Spacer()
            Text(value)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Theme.Colors.textPrimary)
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
                    .foregroundStyle(Theme.Colors.textPrimary)
                Text(subtitle)
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }

            Spacer()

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
