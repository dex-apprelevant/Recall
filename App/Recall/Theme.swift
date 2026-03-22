import SwiftUI

extension Color {
    init(hex: UInt, opacity: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

enum Theme {
    enum Colors {
        static let background = Color(hex: 0x1A1B2E)
        static let cardBackground = Color(hex: 0x252640)
        static let cardElevated = Color(hex: 0x2E2F4A)
        static let accent = Color(hex: 0xF5A623)
        static let correct = Color(hex: 0x4CD964)
        static let incorrect = Color(hex: 0xFF6B6B)
        static let streakGold = Color(hex: 0xF5A623)
        static let textPrimary = Color(hex: 0xEEEEF0)
        static let textSecondary = Color(hex: 0x8E8EA0)
        static let subtleBackground = Color(hex: 0x1A1B2E)
    }

    enum Gradients {
        static let accentButton = LinearGradient(
            colors: [Colors.accent, Color(hex: 0xD4901E)],
            startPoint: .leading,
            endPoint: .trailing
        )
        static let cardGlow = LinearGradient(
            colors: [Colors.accent.opacity(0.08), Colors.accent.opacity(0.02)],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    enum Shadows {
        static func card() -> some ViewModifier { CardShadow() }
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

struct CardShadow: ViewModifier {
    func body(content: Content) -> some View {
        content.shadow(color: Color.black.opacity(0.35), radius: 8, y: 4)
    }
}

extension View {
    func cardShadow() -> some View {
        modifier(CardShadow())
    }
}
