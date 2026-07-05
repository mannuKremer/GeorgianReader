import Observation

@MainActor
@Observable
public final class AlphabetViewModel {
    public var letters: [GeorgianLetter]
    public var selectedLetter: GeorgianLetter?

    private let store: LetterStore
    private let tracker: ProgressTracker

    public init(store: LetterStore = .shared, tracker: ProgressTracker = .shared) {
        self.store = store
        self.tracker = tracker
        self.letters = store.allLetters
    }

    public var progress: LearningProgress { tracker.progress }

    public func selectLetter(_ letter: GeorgianLetter) {
        selectedLetter = letter
    }

    public func isMastered(_ letter: GeorgianLetter) -> Bool {
        tracker.progress.masteredLetterIDs.contains(letter.id)
    }

    public func isSeen(_ letter: GeorgianLetter) -> Bool {
        tracker.progress.seenLetterIDs.contains(letter.id)
    }
}
