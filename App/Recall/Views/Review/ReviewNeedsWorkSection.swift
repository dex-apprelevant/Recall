import SwiftUI

struct ReviewNeedsWorkSection: View {
    let items: [QuizEngine.FrequentlyWrong]
    @Binding var isExpanded: Bool

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            Button {
                withAnimation(.easeInOut(duration: 0.25)) {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(Theme.Colors.incorrect)
                    Text("Needs Work")
                        .font(.headline)
                        .foregroundStyle(Theme.Colors.textPrimary)
                    Spacer()
                    Text("\(items.count)")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                    Image(systemName: "chevron.down")
                        .font(.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .rotationEffect(.degrees(isExpanded ? 0 : -90))
                }
                .padding(Theme.Spacing.md)
                .background(Theme.Colors.cardBackground)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Corner.md))
                .cardShadow()
            }

            if isExpanded {
                ForEach(items, id: \.question.id) { item in
                    NavigationLink {
                        QuestionDetailView(question: item.question)
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                                Text(item.question.text)
                                    .font(Theme.Typography.answerText)
                                    .foregroundStyle(Theme.Colors.textPrimary)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.leading)
                                HStack(spacing: Theme.Spacing.sm) {
                                    Text("Wrong \(item.wrongCount) of \(item.totalCount)")
                                        .font(Theme.Typography.caption)
                                        .foregroundStyle(Theme.Colors.incorrect)
                                    if let chapter = item.question.chapter {
                                        Text(chapter)
                                            .font(Theme.Typography.caption)
                                            .foregroundStyle(Theme.Colors.textSecondary)
                                            .lineLimit(1)
                                    }
                                }
                            }
                            Spacer()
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
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }
}
