import SwiftUI

struct TopicCard: View {
    let topic: Topic

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            Image(systemName: topic.icon)
                .font(.title2)
                .foregroundStyle(Theme.Colors.accent)
                .frame(width: 44, height: 44)
                .background(Theme.Colors.accent.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.sm))

            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                Text(topic.name)
                    .font(.headline)
                if let progress = topic.progress, progress.totalAnswered > 0 {
                    Text("\(Int(progress.accuracy * 100))% accuracy - \(progress.totalAnswered) answered")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(.secondary)
                } else {
                    Text("\(topic.questions.count) questions")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(.secondary)
                }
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
