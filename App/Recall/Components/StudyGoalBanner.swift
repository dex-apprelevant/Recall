import SwiftUI

struct StudyGoalBanner: View {
    let goal: StudyGoal
    let progress: Int
    let fraction: Double
    let isMet: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: Theme.Spacing.sm) {
                Image(systemName: isMet ? "checkmark.circle.fill" : goal.goalType.icon)
                    .font(.system(size: 14))
                    .foregroundStyle(isMet ? Theme.Colors.correct : Theme.Colors.accent)

                Text("\(progress)/\(goal.target) \(goal.progressLabel)")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Theme.Colors.textSecondary)

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Theme.Colors.cardElevated)
                            .frame(height: 4)

                        Capsule()
                            .fill(isMet ? Theme.Colors.correct : Theme.Colors.accent)
                            .frame(width: geometry.size.width * fraction, height: 4)
                    }
                }
                .frame(height: 4)
            }
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, Theme.Spacing.sm)
            .background(Theme.Colors.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.sm))
        }
        .buttonStyle(.plain)
    }
}
