import AVFoundation
import Observation

@MainActor
@Observable
public final class SpeechService {
    public static let shared = SpeechService()

    // The synthesizer must stay retained for the duration of speech.
    private let synthesizer = AVSpeechSynthesizer()
    private let georgianVoice = AVSpeechSynthesisVoice(language: "ka-GE")

    public init() {
        #if !os(macOS)
        // .ambient respects the silent switch and never interrupts other audio.
        try? AVAudioSession.sharedInstance().setCategory(.ambient)
        #endif
    }

    /// Whether a native Georgian voice is installed on this device.
    public var hasGeorgianVoice: Bool { georgianVoice != nil }

    /// Pronounce a letter's Georgian glyph. Audio teaches Georgian pronunciation,
    /// so we always speak the Georgian text — never the romanization.
    public func speak(letter: GeorgianLetter) {
        speakGeorgian(letter.id)
    }

    /// Pronounce a Georgian word or phrase.
    public func speak(word: String) {
        speakGeorgian(word)
    }

    public func stop() {
        synthesizer.stopSpeaking(at: .immediate)
    }

    /// Speak Georgian text with the ka-GE voice. If that voice isn't installed,
    /// stay silent — we never fall back to an English voice or English text.
    private func speakGeorgian(_ text: String) {
        guard let georgianVoice else { return }
        synthesizer.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = georgianVoice
        utterance.rate = 0.4
        synthesizer.speak(utterance)
    }
}
