import SwiftUI

struct QuestionDetailView: View {
    let question: Question

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
                if let chapter = question.chapter {
                    Label(chapter, systemImage: "book.closed")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.accent)
                        .padding(.horizontal, Theme.Spacing.sm)
                        .padding(.vertical, Theme.Spacing.xs)
                        .background(Theme.Colors.accent.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.sm))
                }

                Text(question.text)
                    .font(Theme.Typography.questionText)
                    .foregroundStyle(Theme.Colors.textPrimary)

                VStack(spacing: Theme.Spacing.sm) {
                    ForEach(Array(question.choices.enumerated()), id: \.offset) { index, choice in
                        HStack {
                            Text(choice)
                                .font(Theme.Typography.answerText)
                                .foregroundStyle(
                                    index == question.correctIndex
                                        ? Theme.Colors.correct
                                        : Theme.Colors.textPrimary
                                )
                            Spacer()
                            if index == question.correctIndex {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(Theme.Colors.correct)
                            }
                        }
                        .padding(Theme.Spacing.md)
                        .background(
                            index == question.correctIndex
                                ? Theme.Colors.correct.opacity(0.1)
                                : Theme.Colors.cardBackground
                        )
                        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                    }
                }

                if let explanation = question.explanation {
                    VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                        Label("Explanation", systemImage: "lightbulb")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Theme.Colors.accent)
                        Text(explanation)
                            .font(.subheadline)
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }
                    .padding(Theme.Spacing.md)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Theme.Colors.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                }
            }
            .padding(Theme.Spacing.md)
        }
        .background(Theme.Colors.background)
        .navigationTitle("Question Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}
