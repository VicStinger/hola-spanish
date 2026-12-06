import Foundation

private func c(_ id: String, _ es: String, _ en: String, _ note: String? = nil) -> Card {
    Card(id: id, spanish: es, english: en, note: note)
}

enum CourseData {
    static let lessons: [Lesson] = [
        Lesson(id: "greetings", title: "Greetings", subtitle: "Say hello and be polite", emoji: "👋", cards: [
            c("gr-hola", "Hola", "Hello"),
            c("gr-dias", "Buenos días", "Good morning"),
            c("gr-tardes", "Buenas tardes", "Good afternoon"),
            c("gr-noches", "Buenas noches", "Good evening / good night"),
            c("gr-adios", "Adiós", "Goodbye"),
            c("gr-luego", "Hasta luego", "See you later"),
            c("gr-favor", "Por favor", "Please"),
            c("gr-gracias", "Gracias", "Thank you"),
            c("gr-nada", "De nada", "You're welcome"),
            c("gr-perdon", "Perdón", "Sorry / excuse me")
        ]),
        Lesson(id: "intro", title: "Introductions", subtitle: "Talk about yourself", emoji: "🙋", cards: [
            c("in-llamas", "¿Cómo te llamas?", "What's your name?"),
            c("in-llamo", "Me llamo Ana", "My name is Ana", "Swap in your own name."),
            c("in-gusto", "Mucho gusto", "Nice to meet you"),
            c("in-estas", "¿Cómo estás?", "How are you?"),
            c("in-bien", "Estoy bien, gracias", "I'm fine, thank you"),
            c("in-eres", "¿De dónde eres?", "Where are you from?"),
            c("in-soy", "Soy de Estados Unidos", "I'm from the United States"),
            c("in-poco", "Hablo un poco de español", "I speak a little Spanish")
        ]),
        Lesson(id: "numbers", title: "Numbers 1–10", subtitle: "Count to ten", emoji: "🔢", cards: [
            c("nu-1", "uno", "one"),
            c("nu-2", "dos", "two"),
            c("nu-3", "tres", "three"),
            c("nu-4", "cuatro", "four"),
            c("nu-5", "cinco", "five"),
            c("nu-6", "seis", "six"),
            c("nu-7", "siete", "seven"),
            c("nu-8", "ocho", "eight"),
            c("nu-9", "nueve", "nine"),
            c("nu-10", "diez", "ten")
        ]),
        Lesson(id: "food", title: "Food & Drink", subtitle: "Order at a restaurant", emoji: "🍽️", cards: [
            c("fo-agua", "el agua", "water"),
            c("fo-cafe", "el café", "coffee"),
            c("fo-leche", "la leche", "milk"),
            c("fo-pan", "el pan", "bread"),
            c("fo-manzana", "la manzana", "apple"),
            c("fo-pollo", "el pollo", "chicken"),
            c("fo-arroz", "el arroz", "rice"),
            c("fo-hambre", "Tengo hambre", "I'm hungry"),
            c("fo-sed", "Tengo sed", "I'm thirsty"),
            c("fo-cuenta", "La cuenta, por favor", "The check, please")
        ]),
        Lesson(id: "travel", title: "Getting Around", subtitle: "Directions and travel", emoji: "🧭", cards: [
            c("tr-bano", "¿Dónde está el baño?", "Where is the bathroom?"),
            c("tr-derecha", "a la derecha", "to the right"),
            c("tr-izquierda", "a la izquierda", "to the left"),
            c("tr-recto", "todo recto", "straight ahead"),
            c("tr-aeropuerto", "el aeropuerto", "the airport"),
            c("tr-estacion", "la estación", "the station"),
            c("tr-hotel", "el hotel", "the hotel"),
            c("tr-cuesta", "¿Cuánto cuesta?", "How much does it cost?"),
            c("tr-entiendo", "No entiendo", "I don't understand"),
            c("tr-ingles", "¿Habla inglés?", "Do you speak English?")
        ]),
        Lesson(id: "family", title: "Family", subtitle: "People close to you", emoji: "👨‍👩‍👧", cards: [
            c("fa-madre", "la madre", "mother"),
            c("fa-padre", "el padre", "father"),
            c("fa-hermana", "la hermana", "sister"),
            c("fa-hermano", "el hermano", "brother"),
            c("fa-abuela", "la abuela", "grandmother"),
            c("fa-abuelo", "el abuelo", "grandfather"),
            c("fa-hijo", "el hijo", "son"),
            c("fa-hija", "la hija", "daughter"),
            c("fa-familia", "la familia", "family"),
            c("fa-amigos", "los amigos", "friends")
        ])
    ]

    static var allCards: [Card] { lessons.flatMap { $0.cards } }
}
