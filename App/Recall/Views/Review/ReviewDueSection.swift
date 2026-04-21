import SwiftUI

struct ReviewDueSection: View {
    let dueCount: Int
    let topicsWithDue: [(topic: Topic, count: Int)]

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            HStack {
                Image(systemName: "clock.badge")
                    .foregroundStyle(Theme.Colors.accent)
                Text("Due for Review")
                    .font(.headline)
                    .foregroundStyle(Theme.Colors.textPrimary)
                Spacer()
                Text("\(dueCount)")
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
            .padding(Theme.Spacing.md)
            .background(Theme.Colors.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
            .cardShadow()

            ForEach(topicsWithDue, id: \.topic.id) { item in
                NavigationLink {
                    QuizView(
                        topic: item.topic,
                        mode: .review,
                        questions: QuizEngine.questionsForReview(from: item.topic.questions)
                    )
                } label: {
                    HStack {
                        Image(systemName: item.topic.icon)
                            .foregroundStyle(Theme.Colors.accent)
                        Text(item.topic.name)
                            .foregroundStyle(Theme.Colors.textPrimary)
                        Spacer()
                        Text("\(item.count) due")
                            .font(Theme.Typography.caption)
                            .foregroundStyle(Theme.Colors.textSecondary)
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundStyle(Theme.Colors.textSecondary.opacity(0.5))
                    }
                    .padding(Theme.Spacing.md)
                    .background(Theme.Colors.cardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                    .cardShadow()
                }
            }
        }
    }
}
