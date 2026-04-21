import Foundation

struct QuizEngine {
    static func questionsForPractice(from questions: [Question], count: Int = 10) -> [Question] {
        let cap = max(1, questions.count * 2 / 3)
        let sessionSize = min(count, cap)

        let now = Date()
        let scored = questions.sorted { a, b in
            scoreFor(a, now: now) < scoreFor(b, now: now)
        }

        let candidateCount = max(sessionSize, scored.count * 4 / 5)
        let candidates = Array(scored.prefix(candidateCount))
        return Array(candidates.shuffled().prefix(sessionSize))
    }

    private static func scoreFor(_ q: Question, now: Date) -> Double {
        let base = q.easeFactor * Double(max(q.repetitionCount, 1))

        let recencyPenalty: Double
        if let last = q.lastAnsweredAt {
            let hoursSince = max(0, now.timeIntervalSince(last) / 3600)
            recencyPenalty = max(0, 10.0 - hoursSince)
        } else {
            recencyPenalty = -5.0
        }

        return base + recencyPenalty
    }

    static func questionsForReview(from questions: [Question], limit: Int = 20) -> [Question] {
        let now = Date()
        let due = questions.filter { q in
            guard let nextReview = q.nextReviewDate else {
                return q.lastAnsweredAt != nil // Answered but never scheduled = due
            }
            return nextReview <= now
        }
        return Array(due.sorted { a, b in
            a.easeFactor < b.easeFactor // Hardest first
        }.prefix(limit))
    }

    static let examQuestionCount = 24
    static let examPassingScore = 18

    static func questionsForExam(from questions: [Question]) -> [Question] {
        Array(questions.shuffled().prefix(examQuestionCount))
    }

    struct FrequentlyWrong {
        let question: Question
        let wrongCount: Int
        let totalCount: Int
        var errorRate: Double { Double(wrongCount) / Double(totalCount) }
    }

    static func frequentlyWrongQuestions(answers: [QuizAnswer], questions: [Question]) -> [FrequentlyWrong] {
        let grouped = Dictionary(grouping: answers, by: \.questionId)
        let questionMap = Dictionary(uniqueKeysWithValues: questions.map { ($0.id, $0) })

        return grouped.compactMap { questionId, attempts in
            guard let question = questionMap[questionId] else { return nil }
            let wrong = attempts.filter { !$0.isCorrect }.count
            guard wrong > 0 else { return nil }
            return FrequentlyWrong(question: question, wrongCount: wrong, totalCount: attempts.count)
        }
        .sorted { $0.errorRate > $1.errorRate }
    }

    static func updateSpacedRepetition(question: Question, wasCorrect: Bool) {
        let now = Date()
        question.lastAnsweredAt = now

        if wasCorrect {
            question.repetitionCount += 1
            switch question.repetitionCount {
            case 1:
                question.interval = 1
            case 2:
                question.interval = 6
            default:
                question.interval = Int(Double(question.interval) * question.easeFactor)
            }
            // Adjust ease factor: quality = 5 for correct
            let q = 4.0
            question.easeFactor = max(1.3, question.easeFactor + 0.1 - (5 - q) * (0.08 + (5 - q) * 0.02))
        } else {
            question.repetitionCount = 0
            question.interval = 1
            question.easeFactor = max(1.3, question.easeFactor - 0.2)
        }

        question.nextReviewDate = Calendar.current.date(byAdding: .day, value: question.interval, to: now)
    }
}
