import SwiftUI
import SwiftData

struct StudyGoalSheet: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    var viewModel: StudyGoalViewModel

    @State private var goalType: StudyGoal.GoalType = .questions
    @State private var target: Int = 20
    @State private var period: StudyGoal.Period = .daily

    private let questionPresets = [5, 10, 20, 30, 50]
    private let minutePresets = [5, 10, 15, 20, 30]

    private var presets: [Int] {
        goalType == .questions ? questionPresets : minutePresets
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: Theme.Spacing.lg) {
                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    Text("I want to study")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Theme.Colors.textSecondary)

                    Picker("Type", selection: $goalType) {
                        ForEach(StudyGoal.GoalType.allCases, id: \.self) { type in
                            Text(type.label).tag(type)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    Text("Target")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Theme.Colors.textSecondary)

                    HStack(spacing: Theme.Spacing.sm) {
                        ForEach(presets, id: \.self) { value in
                            Button {
                                target = value
                            } label: {
                                Text("\(value)")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundStyle(target == value ? Theme.Colors.background : Theme.Colors.textPrimary)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, Theme.Spacing.sm)
                                    .background(target == value ? Theme.Colors.accent : Theme.Colors.cardElevated)
                                    .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.sm))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    Text("Every")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Theme.Colors.textSecondary)

                    Picker("Period", selection: $period) {
                        ForEach(StudyGoal.Period.allCases, id: \.self) { p in
                            Text(p.label).tag(p)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Spacer()

                Button {
                    viewModel.saveGoal(type: goalType, target: target, period: period, modelContext: modelContext)
                    dismiss()
                } label: {
                    Text("Save Goal")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Theme.Colors.background)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, Theme.Spacing.md)
                        .background(Theme.Gradients.accentButton)
                        .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                }

                if viewModel.activeGoal != nil {
                    Button {
                        viewModel.removeGoal(modelContext: modelContext)
                        dismiss()
                    } label: {
                        Text("Remove Goal")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(Theme.Colors.incorrect)
                    }
                }
            }
            .padding(Theme.Spacing.lg)
            .background(Theme.Colors.background)
            .navigationTitle("Study Goal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
            }
            .onAppear {
                if let goal = viewModel.activeGoal {
                    goalType = goal.goalType
                    target = goal.target
                    period = goal.goalPeriod
                }
            }
        }
        .presentationDetents([.medium])
    }
}
