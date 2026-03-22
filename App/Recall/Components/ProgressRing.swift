import SwiftUI

struct ProgressRing: View {
    let progress: Double
    let lineWidth: CGFloat
    let size: CGFloat
    var color: Color = Theme.Colors.accent

    var body: some View {
        ZStack {
            // Glow behind the ring
            Circle()
                .stroke(color.opacity(0.2), lineWidth: lineWidth + 4)
                .blur(radius: 4)
            Circle()
                .stroke(Theme.Colors.cardElevated, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: CGFloat(min(progress, 1.0)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(Int(progress * 100))%")
                .font(Theme.Typography.statLabel)
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(width: size, height: size)
    }
}
