import SwiftUI
import SwiftData

struct ReviewView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ReviewViewModel()
    @State private var needsWorkExpanded = false

    private var isEmpty: Bool {
        viewModel.dueQuestions.isEmpty && viewModel.frequentlyWrong.isEmpty
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                AppHeader()

                if isEmpty {
                    VStack(spacing: Theme.Spacing.md) {
                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 48))
                            .foregroundStyle(Theme.Colors.correct)
                        Text("All caught up")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(Theme.Colors.textPrimary)
                        Text("No questions due for review.\nKeep studying to build your review queue.")
                            .font(.subheadline)
                            .foregroundStyle(Theme.Colors.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 80)
                } else {
                    VStack(spacing: Theme.Spacing.lg) {
                        if !viewModel.frequentlyWrong.isEmpty {
                            ReviewNeedsWorkSection(
                                items: viewModel.frequentlyWrong,
                                isExpanded: $needsWorkExpanded
                            )
                        }

                        if !viewModel.dueQuestions.isEmpty {
                            ReviewDueSection(
                                dueCount: viewModel.dueQuestions.count,
                                topicsWithDue: viewModel.topicsWithDue
                            )
                        }
                    }
                    .padding(Theme.Spacing.md)
                }
            }
            .background(Theme.Colors.background)
            .toolbar(.hidden, for: .navigationBar)
            .onAppear {
                viewModel.loadDueQuestions(modelContext: modelContext)
            }
        }
    }
}
