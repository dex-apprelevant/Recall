import SwiftUI

struct StreakView: View {
    let current: Int
    let best: Int

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            VStack(spacing: Theme.Spacing.xs) {
                Image(systemName: "flame.fill")
                    .font(.title2)
                    .foregroundStyle(current > 0 ? Theme.Colors.streakGold : Theme.Colors.textSecondary)
                Text("\(current)")
                    .font(Theme.Typography.statValue)
                    .foregroundStyle(Theme.Colors.textPrimary)
                Text("Current")
                    .font(Theme.Typography.statLabel)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
            .frame(maxWidth: .infinity)

            Divider()
                .background(Theme.Colors.cardElevated)

            VStack(spacing: Theme.Spacing.xs) {
                Image(systemName: "trophy.fill")
                    .font(.title2)
                    .foregroundStyle(Theme.Colors.streakGold)
                Text("\(best)")
                    .font(Theme.Typography.statValue)
                    .foregroundStyle(Theme.Colors.textPrimary)
                Text("Best")
                    .font(Theme.Typography.statLabel)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
        .cardShadow()
    }
}
