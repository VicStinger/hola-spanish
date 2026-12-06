import SwiftUI

struct PracticeView: View {
    @EnvironmentObject private var store: ProgressStore

    private var learnedCards: [Card] {
        CourseData.allCards.filter { store.masteredCardIDs.contains($0.id) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    NavigationLink {
                        QuizView(
                            title: "Mixed quiz",
                            cards: CourseData.allCards,
                            pool: CourseData.allCards,
                            onFinish: { _, _ in }
                        )
                    } label: {
                        PracticeCard(
                            emoji: "🎲",
                            title: "Mixed quiz",
                            subtitle: "10 random questions from every lesson"
                        )
                    }
                    .buttonStyle(.plain)

                    if learnedCards.count >= 4 {
                        NavigationLink {
                            QuizView(
                                title: "Review",
                                cards: learnedCards,
                                pool: CourseData.allCards,
                                onFinish: { _, _ in }
                            )
                        } label: {
                            PracticeCard(
                                emoji: "🔁",
                                title: "Review what you know",
                                subtitle: "\(learnedCards.count) words you've marked as learned"
                            )
                        }
                        .buttonStyle(.plain)
                    } else {
                        Text("Mark a few words as \"Got it\" in a lesson to unlock a review quiz.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.top, 8)
                    }
                }
                .padding()
            }
            .navigationTitle("Practice")
        }
    }
}

private struct PracticeCard: View {
    let emoji: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 14) {
            Text(emoji)
                .font(.largeTitle)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.tertiary)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
