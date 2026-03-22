import SwiftData
import Foundation

@Model
final class StudyGoal {
    @Attribute(.unique) var id: UUID
    var type: String
    var target: Int
    var period: String
    var createdAt: Date
    var isActive: Bool

    init(id: UUID = UUID(), type: String, target: Int, period: String) {
        self.id = id
        self.type = type
        self.target = target
        self.period = period
        self.createdAt = Date()
        self.isActive = true
    }
}

extension StudyGoal {
    enum GoalType: String, CaseIterable {
        case time
        case questions

        var label: String {
            switch self {
            case .time: "Minutes"
            case .questions: "Questions"
            }
        }

        var icon: String {
            switch self {
            case .time: "clock"
            case .questions: "list.number"
            }
        }
    }

    enum Period: String, CaseIterable {
        case daily
        case weekly

        var label: String {
            switch self {
            case .daily: "Daily"
            case .weekly: "Weekly"
            }
        }

        var shortLabel: String {
            switch self {
            case .daily: "today"
            case .weekly: "this week"
            }
        }
    }

    var goalType: GoalType { GoalType(rawValue: type) ?? .questions }
    var goalPeriod: Period { Period(rawValue: period) ?? .daily }

    var unit: String {
        switch goalType {
        case .time: "min"
        case .questions: "questions"
        }
    }

    var progressLabel: String {
        "\(unit) \(goalPeriod.shortLabel)"
    }
}
