import SwiftUI

struct LearnView: View {
    var body: some View {
        NavigationStack {
            List(CourseData.lessons) { lesson in
                NavigationLink {
                    LessonView(lesson: lesson)
                } label: {
                    LessonRow(lesson: lesson)
                }
            }
            .navigationTitle("¡Hola!")
        }
    }
}

private struct LessonRow: View {
    let lesson: Lesson
    @EnvironmentObject private var store: ProgressStore

    var body: some View {
        HStack(spacing: 14) {
            Text(lesson.emoji)
                .font(.largeTitle)

            VStack(alignment: .leading, spacing: 4) {
                Text(lesson.title)
                    .font(.headline)
                Text(lesson.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text("\(store.masteredCount(in: lesson)) of \(lesson.cards.count) words learned")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if store.isCompleted(lesson) {
                Image(systemName: "checkmark.seal.fill")
                    .foregroundColor(.green)
            }
        }
        .padding(.vertical, 4)
    }
}
