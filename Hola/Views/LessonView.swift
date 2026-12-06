import SwiftUI

struct LessonView: View {
    let lesson: Lesson

    @EnvironmentObject private var store: ProgressStore
    @State private var index = 0
    @State private var showEnglish = false
    @State private var deckFinished = false

    private var card: Card { lesson.cards[index] }

    var body: some View {
        Group {
            if deckFinished {
                finishedView
            } else {
                deckView
            }
        }
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var deckView: some View {
        VStack(spacing: 20) {
            ProgressView(value: Double(index), total: Double(lesson.cards.count))

            Text("Card \(index + 1) of \(lesson.cards.count)")
                .font(.footnote)
                .foregroundStyle(.secondary)

            Button { flip() } label: { cardFace }
                .buttonStyle(.plain)

            HStack(spacing: 12) {
                Button { Speaker.shared.speak(card.spanish) } label: {
                    Label("Listen", systemImage: "speaker.wave.2.fill")
                }
                Button { Speaker.shared.speak(card.spanish, slow: true) } label: {
                    Label("Slowly", systemImage: "tortoise.fill")
                }
            }
            .buttonStyle(.bordered)

            Spacer()

            HStack(spacing: 12) {
                Button { next(known: false) } label: {
                    Text("Still learning").frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Button { next(known: true) } label: {
                    Text("Got it").frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .controlSize(.large)
        }
        .padding()
    }

    private var cardFace: some View {
        VStack(spacing: 10) {
            Text(showEnglish ? "English" : "Español")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(showEnglish ? card.english : card.spanish)
                .font(.system(size: 34, weight: .semibold, design: .rounded))
                .multilineTextAlignment(.center)

            if let note = card.note, !showEnglish {
                Text(note)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            Text("Tap to flip")
                .font(.footnote)
                .foregroundStyle(.tertiary)
        }
        .frame(maxWidth: .infinity, minHeight: 240)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }

    private var finishedView: some View {
        let store = self.store
        let lesson = self.lesson

        return VStack(spacing: 18) {
            Spacer()

            Text("🎓")
                .font(.system(size: 64))

            Text("Ready for the quiz?")
                .font(.title2.weight(.semibold))

            Text("You've been through all \(lesson.cards.count) cards. Score 70% or more to complete this lesson.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Spacer()

            NavigationLink {
                QuizView(title: lesson.title, cards: lesson.cards, pool: CourseData.allCards) { score, total in
                    store.completeLesson(lesson, score: score, total: total)
                }
            } label: {
                Text("Start quiz")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }

            Button { restartDeck() } label: {
                Text("Review cards again").frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
        }
        .padding()
    }

    private func flip() {
        withAnimation(.easeInOut(duration: 0.2)) {
            showEnglish.toggle()
        }
    }

    private func next(known: Bool) {
        if known {
            if !store.masteredCardIDs.contains(card.id) {
                store.award(xp: 2)
            }
            store.markMastered(card.id)
        }
        showEnglish = false
        if index + 1 < lesson.cards.count {
            index += 1
        } else {
            deckFinished = true
        }
    }

    private func restartDeck() {
        index = 0
        showEnglish = false
        deckFinished = false
    }
}
