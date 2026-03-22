import Foundation

struct QuizEngine {
    static func questionsForPractice(from questions: [Question], count: Int = 10) -> [Question] {
        let weighted = questions.sorted { a, b in
            // Favor questions with lower ease (harder) and fewer repetitions
            let scoreA = a.easeFactor * Double(max(a.repetitionCount, 1))
            let scoreB = b.easeFactor * Double(max(b.repetitionCount, 1))
            return scoreA < scoreB
        }
        return Array(weighted.shuffled().prefix(count))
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

    static func questionsForExam(from questions: [Question]) -> [Question] {
        questions.shuffled()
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
