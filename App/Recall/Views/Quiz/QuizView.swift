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
            }
        }
        .navigationTitle(navTitle)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Quit") { dismiss() }
                    .foregroundStyle(.secondary)
            }
            if let vm = viewModel {
                ToolbarItem(placement: .topBarTrailing) {
                    Text("\(vm.correctCount) correct")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.correct)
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
