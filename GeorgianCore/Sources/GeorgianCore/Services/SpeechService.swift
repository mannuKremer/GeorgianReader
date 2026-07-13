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

    /// Pronounce a letter: the Georgian sound if a ka-GE voice exists,
    /// otherwise fall back to the romanization in English.
    public func speak(letter: GeorgianLetter) {
        if georgianVoice != nil {
            speak(text: letter.id, voice: georgianVoice)
        } else {
            speak(text: letter.romanization, voice: AVSpeechSynthesisVoice(language: "en-US"))
        }
    }

    /// Pronounce a Georgian word or phrase.
    public func speak(word: String) {
        speak(text: word, voice: georgianVoice ?? AVSpeechSynthesisVoice(language: "en-US"))
    }

    public func stop() {
        synthesizer.stopSpeaking(at: .immediate)
    }

    private func speak(text: String, voice: AVSpeechSynthesisVoice?) {
        synthesizer.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = voice
        utterance.rate = 0.4
        synthesizer.speak(utterance)
    }
}
