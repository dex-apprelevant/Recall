import SwiftUI
import SwiftData

struct QuizView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: QuizViewModel?

    let topic: Topic
    let mode: QuizMode
    let questions: [Question]

    var body: some View {
        Group {
            if let vm = viewModel {
                if vm.isComplete {
                    QuizResultView(
                        mode: vm.mode,
                        correct: vm.correctCount,
                        total: vm.totalQuestions,
                        onDismiss: { dismiss() }
                    )
                } else if vm.currentQuestion != nil {
                    QuestionCardView(
                        viewModel: vm
                    )
                }
            } else {
                ProgressView()
                    .tint(Theme.Colors.accent)
            }
        }
        .background(Theme.Colors.background)
        .navigationTitle(navTitle)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(Theme.Typography.caption.weight(.semibold))
                }
                .foregroundStyle(Theme.Colors.textSecondary)
            }
            if let vm = viewModel {
                ToolbarItem(placement: .topBarTrailing) {
                    HStack(spacing: Theme.Spacing.sm) {
                        Label("\(vm.correctCount)", systemImage: "checkmark.circle.fill")
                            .foregroundStyle(Theme.Colors.correct)
                        Label("\(vm.incorrectCount)", systemImage: "xmark.circle.fill")
                            .foregroundStyle(Theme.Colors.incorrect)
                    }
                    .labelStyle(.titleAndIcon)
                    .font(Theme.Typography.caption)
                    .padding(.horizontal, Theme.Spacing.sm)
                }
            }
        }
        .onAppear {
            if viewModel == nil {
                viewModel = QuizViewModel(
                    topic: topic,
                    mode: mode,
                    questions: questions,
                    modelContext: modelContext
                )
            }
        }
    }

    private var navTitle: String {
        guard let vm = viewModel else { return "" }
        return "\(vm.currentIndex + 1) of \(vm.totalQuestions)"
    }
}
