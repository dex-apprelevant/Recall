import SwiftUI

struct TopicCard: View {
    let topic: Topic

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            Image(systemName: topic.icon)
                .font(.title2)
                .foregroundStyle(Theme.Colors.accent)
                .frame(width: 44, height: 44)
                .background(Theme.Colors.accent.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.sm))

            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                Text(topic.name)
                    .font(.headline)
                    .foregroundStyle(Theme.Colors.textPrimary)
                if let progress = topic.progress, progress.uniqueAnsweredCount > 0 {
                    Text("\(Int(progress.accuracy * 100))% accuracy - \(progress.uniqueAnsweredCount) answered")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                } else {
                    Text("\(topic.questions.count) questions")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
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
