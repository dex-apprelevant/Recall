import SwiftUI
import SwiftData
import Observation

enum QuizMode: String {
    case practice
    case review
    case exam
}

@Observable
@MainActor
final class QuizViewModel {
    var currentIndex: Int = 0
    var selectedAnswer: Int? = nil
    var isShowingFeedback: Bool = false
    var isComplete: Bool = false
    var correctCount: Int = 0
    var incorrectCount: Int = 0

    let questions: [Question]
    let topic: Topic
    let mode: QuizMode
    private let modelContext: ModelContext
    private var attempt: QuizAttempt

    var currentQuestion: Question? {
        guard currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }

    var totalQuestions: Int { questions.count }
    var progress: Double { totalQuestions == 0 ? 0 : Double(currentIndex) / Double(totalQuestions) }

    init(topic: Topic, mode: QuizMode, questions: [Question], modelContext: ModelContext) {
        self.topic = topic
        self.mode = mode
        self.questions = questions
        self.modelContext = modelContext
        self.attempt = QuizAttempt(topicId: topic.id, totalQuestions: questions.count, mode: mode.rawValue)
        modelContext.insert(attempt)
    }

    func selectAnswer(_ index: Int) {
        guard !isShowingFeedback, let question = currentQuestion else { return }
        selectedAnswer = index
        isShowingFeedback = true

        let isCorrect = index == question.correctIndex
        if isCorrect { correctCount += 1 } else { incorrectCount += 1 }

        let answer = QuizAnswer(questionId: question.id, selectedIndex: index, isCorrect: isCorrect)
        answer.attempt = attempt
        modelContext.insert(answer)

        QuizEngine.updateSpacedRepetition(question: question, wasCorrect: isCorrect)
    }

    func nextQuestion() {
        selectedAnswer = nil
        isShowingFeedback = false
        currentIndex += 1

        if currentIndex >= questions.count {
            completeQuiz()
        }
    }

    private func completeQuiz() {
        isComplete = true
        attempt.completedAt = Date()
        attempt.correctCount = correctCount

        if let progress = topic.progress {
            progress.totalCorrect += correctCount
            progress.lastStudiedAt = Date()

            let allCorrectInRow = correctCount == questions.count
            if allCorrectInRow {
                progress.currentStreak += 1
                progress.bestStreak = max(progress.bestStreak, progress.currentStreak)
            } else {
                progress.currentStreak = 0
            }

            let mastered = topic.questions.filter { $0.interval >= 21 }
            progress.masteredCount = mastered.count
        }

        ProgressSyncService.sync(topic: topic, modelContext: modelContext)
        try? modelContext.save()
    }
}
