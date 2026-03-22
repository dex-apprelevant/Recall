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
                                .fill(Color.secondary.opacity(0.15))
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
                        Text(explanation)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(Theme.Spacing.md)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Theme.Colors.cardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                    }

                    // Next button
                    if viewModel.isShowingFeedback {
                        Button {
                            viewModel.nextQuestion()
                        } label: {
                            Text(viewModel.currentIndex + 1 >= viewModel.totalQuestions ? "See Results" : "Next")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, Theme.Spacing.md)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Theme.Colors.accent)
                    }
                }
                .padding(Theme.Spacing.md)
            }
            .background(Theme.Colors.subtleBackground)
        }
    }
}
