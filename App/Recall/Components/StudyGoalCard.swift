import SwiftUI

struct StudyGoalCard: View {
    let goal: StudyGoal
    let progress: Int
    let fraction: Double
    let isMet: Bool
    let onEdit: () -> Void

    var body: some View {
        Button(action: onEdit) {
            HStack(spacing: Theme.Spacing.md) {
                ZStack {
                    ProgressRing(
                        progress: fraction,
                        lineWidth: 6,
                        size: 56,
                        color: isMet ? Theme.Colors.correct : Theme.Colors.accent
                    )
                    if isMet {
                        Image(systemName: "checkmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(Theme.Colors.correct)
                    }
                }

                VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                    Text(isMet ? "Goal reached!" : "Study Goal")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(isMet ? Theme.Colors.correct : Theme.Colors.textPrimary)

                    Text("\(progress) / \(goal.target) \(goal.progressLabel)")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
            .padding(Theme.Spacing.md)
            .background(Theme.Colors.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
            .cardShadow()
        }
        .buttonStyle(.plain)
        .sensoryFeedback(.success, trigger: isMet)
    }
}

struct StudyGoalPromptCard: View {
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: Theme.Spacing.sm) {
                Image(systemName: "target")
                    .font(.title3)
                    .foregroundStyle(Theme.Colors.accent)

                Text("Set a study goal")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Theme.Colors.textPrimary)

                Spacer()

                Image(systemName: "plus.circle.fill")
                    .font(.title3)
                    .foregroundStyle(Theme.Colors.accent)
            }
            .padding(Theme.Spacing.md)
            .background(Theme.Colors.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
            .cardShadow()
        }
        .buttonStyle(.plain)
    }
}
