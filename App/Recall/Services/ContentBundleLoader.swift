import SwiftData
import Foundation

struct TopicBundle: Codable {
    let topic: TopicData
    let chapters: [ChapterData]

    struct TopicData: Codable {
        let name: String
        let icon: String
        let bundleKey: String
    }

    struct ChapterData: Codable {
        let name: String
        let questions: [QuestionData]
    }

    struct QuestionData: Codable {
        let text: String
        let choices: [String]
        let correctIndex: Int
        let explanation: String?
        let difficulty: Int?
    }
}

struct ContentBundleLoader {
    static func loadIfNeeded(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<Topic>(predicate: #Predicate { $0.bundleKey == "life-in-the-uk" })
        guard case .some(0) = try? modelContext.fetchCount(descriptor) else { return }

        guard let url = Bundle.main.url(forResource: "life-in-the-uk", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let bundle = try? JSONDecoder().decode(TopicBundle.self, from: data) else { return }

        let topic = Topic(
            name: bundle.topic.name,
            icon: bundle.topic.icon,
            bundleKey: bundle.topic.bundleKey
        )
        modelContext.insert(topic)

        let progress = UserProgress()
        progress.topic = topic
        modelContext.insert(progress)

        for chapter in bundle.chapters {
            for q in chapter.questions {
                let question = Question(
                    text: q.text,
                    choices: q.choices,
                    correctIndex: q.correctIndex,
                    explanation: q.explanation,
                    chapter: chapter.name,
                    difficulty: q.difficulty ?? 1
                )
                question.topic = topic
                modelContext.insert(question)
            }
        }

        try? modelContext.save()
    }
}
