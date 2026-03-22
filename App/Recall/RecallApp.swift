import SwiftUI
import SwiftData

@main
struct RecallApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [
            Topic.self,
            Question.self,
            QuizAttempt.self,
            QuizAnswer.self,
            UserProgress.self
        ])
    }
}
