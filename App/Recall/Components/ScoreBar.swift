import SwiftUI

struct ScoreBar: View {
    let correct: Int
    let total: Int

    private var percentage: Double {
        total == 0 ? 0 : Double(correct) / Double(total)
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.xs) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Theme.Colors.cardElevated)
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Theme.Colors.correct)
                        .frame(width: geo.size.width * percentage)
                }
            }
            .frame(height: 8)

            HStack {
                Text("\(correct)/\(total) correct")
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
                Spacer()
                Text("\(Int(percentage * 100))%")
                    .font(Theme.Typography.caption.weight(.semibold))
                    .foregroundStyle(percentage >= 0.75 ? Theme.Colors.correct : Theme.Colors.incorrect)
            }
        }
    }
}
