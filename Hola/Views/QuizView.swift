import SwiftUI
import UIKit

struct QuizQuestion: Identifiable {
    let id = UUID()
    let card: Card
    let promptIsSpanish: Bool
    let options: [Card]

    var prompt: String { promptIsSpanish ? card.spanish : card.english }

    var heading: String {
        promptIsSpanish ? "What does this mean?" : "How do you say this in Spanish?"
    }

    func text(for option: Card) -> String {
        promptIsSpanish ? option.english : option.spanish
    }

    static func make(from cards: [Card], pool: [Card], limit: Int = 10) -> [QuizQuestion] {
        cards.shuffled().prefix(limit).map { card in
            let distractors = Array(pool.filter { $0.id != card.id }.shuffled().prefix(3))
            return QuizQuestion(
                card: card,
                promptIsSpanish: Bool.random(),
                options: (distractors + [card]).shuffled()
            )
        }
    }
}

struct QuizView: View {
    let title: String
    let cards: [Card]
    let pool: [Card]
    let onFinish: (Int, Int) -> Void

    @EnvironmentObject private var store: ProgressStore
    @Environment(\.dismiss) private var dismiss

    @State private var questions: [QuizQuestion]
    @State private var index = 0
    @State private var selected: Card?
    @State private var score = 0
    @State private var finished = false

    init(title: String, cards: [Card], pool: [Card], onFinish: @escaping (Int, Int) -> Void) {
        self.title = title
        self.cards = cards
        self.pool = pool
        self.onFinish = onFinish
        _questions = State(initialValue: QuizQuestion.make(from: cards, pool: pool))
    }

    var body: some View {
        Group {
            if finished {
                resultView
            } else if questions.isEmpty {
                Text("Nothing to practice yet.")
                    .foregroundStyle(.secondary)
            } else {
                questionView
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var questionView: some View {
        let question = questions[index]
        let isLast = index + 1 >= questions.count

        return VStack(spacing: 20) {
            ProgressView(value: Double(index), total: Double(questions.count))

            Text(question.heading)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(question.prompt)
                .font(.title.weight(.semibold))
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, minHeight: 90)

            VStack(spacing: 12) {
                ForEach(question.options) { option in
                    Button { choose(option, for: question) } label: {
                        Text(question.text(for: option))
                            .font(.title3)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(optionColor(for: option, in: question))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .buttonStyle(.plain)
                }
            }

            Spacer()

            if let picked = selected {
                VStack(spacing: 12) {
                    Text(feedback(picked: picked, question: question))
                        .font(.subheadline)
                        .multilineTextAlignment(.center)

                    Button { advance() } label: {
                        Text(isLast ? "See results" : "Next")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
            }
        }
        .padding()
    }

    private var resultView: some View {
        let passed = score * 10 >= questions.count * 7
        let message: String = passed
            ? "Great work! You earned \(score * 10) XP."
            : "Good effort. Repetition is how it sticks, so give it another go."

        return VStack(spacing: 18) {
            Spacer()

            Text(passed ? "🎉" : "💪")
                .font(.system(size: 64))

            Text("\(score) / \(questions.count)")
                .font(.system(size: 48, weight: .bold, design: .rounded))

            Text(message)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Spacer()

            Button { restart() } label: {
                Text("Try again").frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)

            Button { dismiss() } label: {
                Text("Done").frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }

    private func optionColor(for option: Card, in question: QuizQuestion) -> Color {
        guard let picked = selected else { return Color(.secondarySystemBackground) }
        if option.id == question.card.id { return Color.green.opacity(0.35) }
        if option.id == picked.id { return Color.red.opacity(0.35) }
        return Color(.secondarySystemBackground)
    }

    private func feedback(picked: Card, question: QuizQuestion) -> String {
        if picked.id == question.card.id {
            return "¡Correcto!"
        }
        return "Not quite: \(question.card.spanish) means \"\(question.card.english)\"."
    }

    private func choose(_ option: Card, for question: QuizQuestion) {
        guard selected == nil else { return }
        selected = option

        let haptics = UINotificationFeedbackGenerator()
        if option.id == question.card.id {
            score += 1
            store.markMastered(question.card.id)
            store.award(xp: 10)
            haptics.notificationOccurred(.success)
        } else {
            haptics.notificationOccurred(.error)
        }

        Speaker.shared.speak(question.card.spanish)
    }

    private func advance() {
        if index + 1 < questions.count {
            index += 1
            selected = nil
        } else {
            onFinish(score, questions.count)
            finished = true
        }
    }

    private func restart() {
        questions = QuizQuestion.make(from: cards, pool: pool)
        index = 0
        selected = nil
        score = 0
        finished = false
    }
}
