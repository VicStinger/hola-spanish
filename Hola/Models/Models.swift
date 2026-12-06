import Foundation

struct Card: Identifiable, Hashable {
    let id: String
    let spanish: String
    let english: String
    var note: String? = nil
}

struct Lesson: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let emoji: String
    let cards: [Card]
}
