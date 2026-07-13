import Observation

@MainActor
@Observable
public final class FlashcardViewModel {
    public var session: FlashcardSession = FlashcardSession()

    private let store: LetterStore
    private let tracker: ProgressTracker

    public init(store: LetterStore = .shared, tracker: ProgressTracker = .shared) {
        self.store = store
        self.tracker = tracker
        startSession()
    }

    public var progress: LearningProgress { tracker.progress }

    public func startSession(letterCount: Int = 10) {
        let letters = store.randomSubset(count: letterCount, excluding: tracker.progress.masteredLetterIDs)
        session = FlashcardSession(queue: letters)
    }

    public func resetProgress() {
        tracker.resetProgress()
        startSession()
    }

    public func showLetter(_ letter: GeorgianLetter) {
        session = FlashcardSession(queue: [letter], currentIndex: 0, isRevealed: true)
    }

    public func reveal() {
        session.isRevealed = true
    }

    public func markKnown() {
        if let letter = session.currentLetter {
            tracker.markMastered(letter)
        }
        advance()
    }

    public func markUnknown() {
        if let letter = session.currentLetter {
            tracker.markUnknown(letter)
        }
        advance()
    }

    private func advance() {
        session.currentIndex += 1
        session.isRevealed = false
        if session.isComplete {
            tracker.incrementSession()
        }
    }
}
