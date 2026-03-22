import SwiftUI

struct QuizResultView: View {
    let correct: Int
    let total: Int
    let onDismiss: () -> Void

    private var percentage: Double {
        total == 0 ? 0 : Double(correct) / Double(total)
    }

    private var emoji: String {
        if percentage >= 0.9 { return "Excellent!" }
        if percentage >= 0.75 { return "Great job!" }
        if percentage >= 0.5 { return "Not bad!" }
        return "Keep studying!"
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.xl) {
            Spacer()

            VStack(spacing: Theme.Spacing.md) {
                ProgressRing(
                    progress: percentage,
                    lineWidth: 10,
                    size: 120,
                    color: percentage >= 0.75 ? Theme.Colors.correct : percentage >= 0.5 ? Theme.Colors.streakGold : Theme.Colors.incorrect
                )

                Text(emoji)
                    .font(.title2.weight(.bold))

                Text("\(correct) out of \(total)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }

            ScoreBar(correct: correct, total: total)
                .padding(.horizontal, Theme.Spacing.xl)

            Spacer()

            Button {
                onDismiss()
            } label: {
                Text("Done")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, Theme.Spacing.md)
            }
            .buttonStyle(.borderedProminent)
            .tint(Theme.Colors.accent)
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.bottom, Theme.Spacing.lg)
        }
        .background(Theme.Colors.subtleBackground)
        .navigationBarBackButtonHidden(true)
    }
}
