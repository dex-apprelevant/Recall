import SwiftUI

struct AnswerButton: View {
    let index: Int
    let text: String
    let isSelected: Bool
    let isCorrect: Bool
    let showFeedback: Bool
    let action: () -> Void

    private var backgroundColor: Color {
        guard showFeedback else {
            return isSelected ? Theme.Colors.accent.opacity(0.15) : Theme.Colors.cardBackground
        }
        if isCorrect { return Theme.Colors.correct.opacity(0.15) }
        if isSelected { return Theme.Colors.incorrect.opacity(0.15) }
        return Theme.Colors.cardBackground
    }

    private var borderColor: Color {
        guard showFeedback else {
            return isSelected ? Theme.Colors.accent : .clear
        }
        if isCorrect { return Theme.Colors.correct }
        if isSelected { return Theme.Colors.incorrect }
        return .clear
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Spacing.sm) {
                Text(letterForIndex(index))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(showFeedback && isSelected ? .primary : .secondary)
                    .frame(width: 28, height: 28)
                    .background(backgroundColor.opacity(0.5))
                    .clipShape(Circle())

                Text(text)
                    .font(Theme.Typography.answerText)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)

                Spacer()

                if showFeedback {
                    if isCorrect && isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(Theme.Colors.correct)
                    } else if isSelected && !isCorrect {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(Theme.Colors.incorrect)
                    } else if isCorrect {
                        Image(systemName: "checkmark.circle")
                            .foregroundStyle(Theme.Colors.correct)
                    }
                }
            }
            .padding(Theme.Spacing.md)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Corner.md)
                    .strokeBorder(borderColor, lineWidth: showFeedback || isSelected ? 2 : 0)
            )
        }
        .buttonStyle(.plain)
        .disabled(showFeedback)
    }

    private func letterForIndex(_ i: Int) -> String {
        ["A", "B", "C", "D", "E", "F"][safe: i] ?? "\(i)"
    }
}

private extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
