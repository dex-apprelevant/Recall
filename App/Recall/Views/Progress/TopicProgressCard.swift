import SwiftUI

struct TopicProgressCard: View {
    let topic: Topic

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            HStack {
                Image(systemName: topic.icon)
                    .foregroundStyle(Theme.Colors.accent)
                Text(topic.name)
                    .font(.headline)
                    .foregroundStyle(Theme.Colors.textPrimary)
                Spacer()
            }

            if let progress = topic.progress, progress.uniqueAnsweredCount > 0 {
                HStack(spacing: Theme.Spacing.lg) {
                    ProgressRing(
                        progress: progress.accuracy,
                        lineWidth: 5,
                        size: 56,
                        color: progress.accuracy >= 0.75 ? Theme.Colors.correct : Theme.Colors.accent
                    )

                    VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                        ProgressStat(label: "Answered", value: "\(progress.uniqueAnsweredCount) / \(topic.questions.count)")
                        ProgressStat(label: "Mastered", value: "\(progress.masteredCount)")
                        ProgressStat(label: "Current streak", value: "\(progress.currentStreak)")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            } else {
                Text("Not started yet")
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
        .cardShadow()
    }
}

private struct ProgressStat: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)
            Spacer()
            Text(value)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Theme.Colors.textPrimary)
        }
    }
}
