import SwiftUI

struct StatsView: View {
    @EnvironmentObject private var store: ProgressStore
    @AppStorage("voiceLocale") private var voiceLocale = "es-MX"
    @State private var confirmReset = false

    var body: some View {
        NavigationStack {
            List {
                Section("Overview") {
                    LabeledContent("Total XP", value: "\(store.xp)")
                    LabeledContent("Day streak", value: "\(store.currentStreak)")
                    LabeledContent(
                        "Words learned",
                        value: "\(store.masteredCardIDs.count) / \(CourseData.allCards.count)"
                    )
                    LabeledContent(
                        "Lessons completed",
                        value: "\(store.completedLessonIDs.count) / \(CourseData.lessons.count)"
                    )
                }

                Section("Best quiz scores") {
                    ForEach(CourseData.lessons) { lesson in
                        LabeledContent(lesson.title, value: scoreText(for: lesson))
                    }
                }

                Section("Voice") {
                    Picker("Accent", selection: $voiceLocale) {
                        Text("Latin America").tag("es-MX")
                        Text("Spain").tag("es-ES")
                    }

                    Button("Hear a sample") {
                        Speaker.shared.speak("Hola, ¿cómo estás?")
                    }
                }

                Section {
                    Button("Reset progress", role: .destructive) {
                        confirmReset = true
                    }
                }
            }
            .navigationTitle("Progress")
            .confirmationDialog(
                "Erase all progress?",
                isPresented: $confirmReset,
                titleVisibility: .visible
            ) {
                Button("Erase everything", role: .destructive) {
                    store.resetAll()
                }
                Button("Cancel", role: .cancel) {}
            }
        }
    }

    private func scoreText(for lesson: Lesson) -> String {
        guard let best = store.bestScores[lesson.id] else { return "—" }
        return "\(best) / \(min(10, lesson.cards.count))"
    }
}
