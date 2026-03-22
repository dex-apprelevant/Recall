import SwiftUI

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var goalViewModel = StudyGoalViewModel()
    @State private var showingGoalSheet = false

    var body: some View {
        NavigationStack {
            List {
                Section("Study") {
                    Button {
                        showingGoalSheet = true
                    } label: {
                        HStack {
                            Label("Study Goal", systemImage: "target")
                            Spacer()
                            if let goal = goalViewModel.activeGoal {
                                Text("\(goal.target) \(goal.progressLabel)")
                                    .foregroundStyle(.secondary)
                            } else {
                                Text("Not set")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .foregroundStyle(.primary)
                }

                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
            .onAppear {
                goalViewModel.load(modelContext: modelContext)
            }
            .sheet(isPresented: $showingGoalSheet) {
                StudyGoalSheet(viewModel: goalViewModel)
            }
            .onChange(of: showingGoalSheet) { _, showing in
                if !showing {
                    goalViewModel.load(modelContext: modelContext)
                }
            }
        }
    }
}
