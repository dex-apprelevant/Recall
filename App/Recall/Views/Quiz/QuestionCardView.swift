import SwiftUI

struct QuestionCardView: View {
    var viewModel: QuizViewModel

    var body: some View {
        if let question = viewModel.currentQuestion {
            ScrollView {
                VStack(spacing: Theme.Spacing.lg) {
                    // Progress bar
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Theme.Colors.cardElevated)
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Theme.Colors.accent)
                                .frame(width: geo.size.width * viewModel.progress)
                                .animation(.easeInOut(duration: 0.3), value: viewModel.progress)
                        }
                    }
                    .frame(height: 4)

                    // Question text
                    Text(question.text)
                        .font(Theme.Typography.questionText)
                        .foregroundStyle(Theme.Colors.textPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    // Answer choices
                    VStack(spacing: Theme.Spacing.sm) {
                        ForEach(Array(question.choices.enumerated()), id: \.offset) { index, choice in
                            AnswerButton(
                                index: index,
                                text: choice,
                                isSelected: viewModel.selectedAnswer == index,
                                isCorrect: index == question.correctIndex,
                                showFeedback: viewModel.isShowingFeedback,
                                action: { viewModel.selectAnswer(index) }
                            )
                        }
                    }

                    // Explanation
                    if viewModel.isShowingFeedback, let explanation = question.explanation {
                        HStack(spacing: Theme.Spacing.sm) {
                            Image(systemName: "lightbulb.fill")
                                .foregroundStyle(Theme.Colors.accent)
                            Text(explanation)
                                .font(.subheadline)
                                .foregroundStyle(Theme.Colors.textSecondary)
                        }
                        .padding(Theme.Spacing.md)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Theme.Colors.accent.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                    }

                    // Next button
                    if viewModel.isShowingFeedback {
                        Button {
                            viewModel.nextQuestion()
                        } label: {
                            Text(viewModel.currentIndex + 1 >= viewModel.totalQuestions ? "See Results" : "Next")
                                .font(.headline)
                                .foregroundStyle(Theme.Colors.background)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, Theme.Spacing.md)
                                .background(Theme.Gradients.accentButton)
                                .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(Theme.Spacing.md)
            }
            .background(Theme.Colors.background)
        }
    }
}
