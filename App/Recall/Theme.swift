import SwiftUI

enum Theme {
    enum Colors {
        static let accent = Color.blue
        static let correct = Color.green
        static let incorrect = Color.red
        static let streakGold = Color.orange
        static let subtleBackground = Color(.systemGroupedBackground)
        static let cardBackground = Color(.secondarySystemGroupedBackground)
    }

    enum Typography {
        static let questionText: Font = .system(size: 18, weight: .medium)
        static let answerText: Font = .system(size: 16)
        static let caption: Font = .system(size: 13, weight: .regular)
        static let statValue: Font = .system(size: 28, weight: .bold, design: .rounded)
        static let statLabel: Font = .system(size: 12, weight: .medium)
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }

    enum Corner {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
    }
}
