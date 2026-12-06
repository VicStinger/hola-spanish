import AVFoundation

/// Speaks Spanish text aloud with the built-in system voices.
final class Speaker {
    static let shared = Speaker()

    private let synthesizer = AVSpeechSynthesizer()

    func speak(_ text: String, slow: Bool = false) {
        let locale = UserDefaults.standard.string(forKey: "voiceLocale") ?? "es-MX"

        synthesizer.stopSpeaking(at: .immediate)

        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: locale)
            ?? AVSpeechSynthesisVoice(language: "es-ES")
        utterance.rate = slow ? 0.35 : AVSpeechUtteranceDefaultSpeechRate * 0.9

        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
        try? session.setActive(true)

        synthesizer.speak(utterance)
    }
}
