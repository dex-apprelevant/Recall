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
            return isSelected ? Theme.Colors.accent.opacity(0.28) : Theme.Colors.cardBackground
        }
        if isCorrect { return Theme.Colors.correct.opacity(0.28) }
        if isSelected { return Theme.Colors.incorrect.opacity(0.28) }
        return Theme.Colors.cardBackground
    }

    private var borderColor: Color {
        guard showFeedback else {
            return isSelected ? Theme.Colors.accent : Theme.Colors.cardBackground.opacity(0.5)
        }
        if isCorrect { return Theme.Colors.correct }
        if isSelected { return Theme.Colors.incorrect }
        return Theme.Colors.cardBackground.opacity(0.5)
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Spacing.sm) {
                Text(letterForIndex(index))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(feedbackLetterColor)
                    .frame(width: 28, height: 28)
                    .background(feedbackLetterBackground)
                    .clipShape(Circle())

                Text(text)
                    .font(Theme.Typography.answerText)
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .multilineTextAlignment(.leading)

                Spacer(minLength: 0)

                Image(systemName: feedbackIconName)
                    .foregroundStyle(feedbackIconColor)
                    .opacity(showFeedback && (isCorrect || isSelected) ? 1 : 0)
            }
            .padding(Theme.Spacing.md)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Corner.md)
                    .strokeBorder(borderColor, lineWidth: showFeedback || isSelected ? 2 : 1)
            )
        }
        .buttonStyle(.plain)
        .disabled(showFeedback)
    }

    private var feedbackLetterColor: Color {
        if showFeedback && isCorrect { return Theme.Colors.correct }
        if showFeedback && isSelected { return Theme.Colors.incorrect }
        if isSelected { return Theme.Colors.accent }
        return Theme.Colors.textSecondary
    }

    private var feedbackLetterBackground: Color {
        if showFeedback && isCorrect { return Theme.Colors.correct.opacity(0.35) }
        if showFeedback && isSelected { return Theme.Colors.incorrect.opacity(0.35) }
        if isSelected { return Theme.Colors.accent.opacity(0.35) }
        return Theme.Colors.cardElevated
    }

    private var feedbackIconName: String {
        if isCorrect && isSelected { return "checkmark.circle.fill" }
        if isSelected && !isCorrect { return "xmark.circle.fill" }
        if isCorrect { return "checkmark.circle" }
        return "checkmark.circle"
    }

    private var feedbackIconColor: Color {
        if isCorrect { return Theme.Colors.correct }
        if isSelected { return Theme.Colors.incorrect }
        return .clear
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
