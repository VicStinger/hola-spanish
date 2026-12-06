import Foundation
import SwiftUI

final class ProgressStore: ObservableObject {
    @Published private(set) var xp: Int
    @Published private(set) var streak: Int
    @Published private(set) var completedLessonIDs: Set<String>
    @Published private(set) var masteredCardIDs: Set<String>
    @Published private(set) var bestScores: [String: Int]
    private var lastStudyDay: Date?

    private let defaults: UserDefaults

    private enum Key {
        static let xp = "xp"
        static let streak = "streak"
        static let completed = "completedLessons"
        static let mastered = "masteredCards"
        static let best = "bestScores"
        static let lastDay = "lastStudyDay"
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        xp = defaults.integer(forKey: Key.xp)
        streak = defaults.integer(forKey: Key.streak)
        completedLessonIDs = Set(defaults.stringArray(forKey: Key.completed) ?? [])
        masteredCardIDs = Set(defaults.stringArray(forKey: Key.mastered) ?? [])
        bestScores = defaults.dictionary(forKey: Key.best) as? [String: Int] ?? [:]
        lastStudyDay = defaults.object(forKey: Key.lastDay) as? Date
    }

    /// Streak as shown to the user: it lapses if no study happened today or yesterday.
    var currentStreak: Int {
        guard let last = lastStudyDay else { return 0 }
        let today = Calendar.current.startOfDay(for: Date())
        let days = Calendar.current.dateComponents([.day], from: last, to: today).day ?? 0
        return days <= 1 ? streak : 0
    }

    func isCompleted(_ lesson: Lesson) -> Bool {
        completedLessonIDs.contains(lesson.id)
    }

    func masteredCount(in lesson: Lesson) -> Int {
        lesson.cards.filter { masteredCardIDs.contains($0.id) }.count
    }

    func recordActivity() {
        let today = Calendar.current.startOfDay(for: Date())
        if let last = lastStudyDay {
            let days = Calendar.current.dateComponents([.day], from: last, to: today).day ?? 0
            if days == 0 { return }
            streak = days == 1 ? streak + 1 : 1
        } else {
            streak = 1
        }
        lastStudyDay = today
        defaults.set(streak, forKey: Key.streak)
        defaults.set(today, forKey: Key.lastDay)
    }

    func award(xp amount: Int) {
        guard amount > 0 else { return }
        xp += amount
        defaults.set(xp, forKey: Key.xp)
        recordActivity()
    }

    func markMastered(_ cardID: String) {
        guard !masteredCardIDs.contains(cardID) else { return }
        masteredCardIDs.insert(cardID)
        defaults.set(Array(masteredCardIDs), forKey: Key.mastered)
    }

    func completeLesson(_ lesson: Lesson, score: Int, total: Int) {
        if score > (bestScores[lesson.id] ?? 0) {
            bestScores[lesson.id] = score
            defaults.set(bestScores, forKey: Key.best)
        }
        if total > 0 && score * 10 >= total * 7 {
            completedLessonIDs.insert(lesson.id)
            defaults.set(Array(completedLessonIDs), forKey: Key.completed)
        }
    }

    func resetAll() {
        for key in [Key.xp, Key.streak, Key.completed, Key.mastered, Key.best, Key.lastDay] {
            defaults.removeObject(forKey: key)
        }
        xp = 0
        streak = 0
        completedLessonIDs = []
        masteredCardIDs = []
        bestScores = [:]
        lastStudyDay = nil
    }
}
