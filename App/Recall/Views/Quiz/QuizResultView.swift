import SwiftUI

struct QuizResultView: View {
    let correct: Int
    let total: Int
    let onDismiss: () -> Void

    private var percentage: Double {
        total == 0 ? 0 : Double(correct) / Double(total)
    }

    private var message: String {
        if percentage >= 0.9 { return "Excellent!" }
        if percentage >= 0.75 { return "Great job!" }
        if percentage >= 0.5 { return "Not bad!" }
        return "Keep studying!"
    }

    private var ringColor: Color {
        if percentage >= 0.75 { return Theme.Colors.correct }
        if percentage >= 0.5 { return Theme.Colors.streakGold }
        return Theme.Colors.incorrect
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.xl) {
            Spacer()

            VStack(spacing: Theme.Spacing.md) {
                ProgressRing(
                    progress: percentage,
                    lineWidth: 10,
                    size: 120,
                    color: ringColor
                )

                Text(message)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(Theme.Colors.textPrimary)

                Text("\(correct) out of \(total)")
                    .font(.headline)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }

            ScoreBar(correct: correct, total: total)
                .padding(.horizontal, Theme.Spacing.xl)

            Spacer()

            Button {
                onDismiss()
            } label: {
                Text("Done")
                    .font(.headline)
                    .foregroundStyle(Theme.Colors.background)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, Theme.Spacing.md)
                    .background(Theme.Gradients.accentButton)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
            }
            .buttonStyle(.plain)
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.bottom, Theme.Spacing.lg)
        }
        .background(Theme.Colors.background)
        .navigationBarBackButtonHidden(true)
    }
}
