import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        TabView {
            TopicListView()
                .tabItem { Label("Study", systemImage: "book") }
            ReviewView()
                .tabItem { Label("Review", systemImage: "arrow.counterclockwise") }
            ProgressOverviewView()
                .tabItem { Label("Progress", systemImage: "chart.bar") }
        }
        .tint(Theme.Colors.accent)
        .onAppear {
            ContentBundleLoader.loadIfNeeded(modelContext: modelContext)
            ProgressSyncService.syncAll(modelContext: modelContext)
        }
    }
}
