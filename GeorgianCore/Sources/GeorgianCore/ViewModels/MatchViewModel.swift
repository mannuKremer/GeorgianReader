import Foundation
import Observation

@MainActor
@Observable
public final class MatchViewModel {
    public var session: MatchSession = MatchSession()
    /// The most recently matched letter, for the view to confirm with audio/haptics.
    public private(set) var lastMatchedLetter: GeorgianLetter?

    private var flashTask: Task<Void, Never>?
    private let store: LetterStore
    private let tracker: ProgressTracker

    public init(store: LetterStore = .shared, tracker: ProgressTracker = .shared) {
        self.store = store
        self.tracker = tracker
        startSession()
    }

    public var progress: LearningProgress { tracker.progress }

    public func startSession(pairCount: Int = 6) {
        flashTask?.cancel()
        flashTask = nil
        let letters = store.randomSubset(count: pairCount)
        let leftItems  = letters.map { MatchItem(letterID: $0.id, display: $0.id) }.shuffled()
        let rightItems = letters.map { MatchItem(letterID: $0.id, display: $0.romanization) }.shuffled()
        session = MatchSession(leftItems: leftItems, rightItems: rightItems)
        lastMatchedLetter = nil
    }

    public func selectLeft(_ item: MatchItem) {
        guard !item.isMatched, session.flashingWrongItemIDs.isEmpty else { return }
        session.selectedLeftID = item.letterID
        checkForMatch()
    }

    public func selectRight(_ item: MatchItem) {
        guard !item.isMatched, session.flashingWrongItemIDs.isEmpty else { return }
        session.selectedRightID = item.letterID
        checkForMatch()
    }

    private func checkForMatch() {
        guard let leftID = session.selectedLeftID,
              let rightID = session.selectedRightID else { return }

        if leftID == rightID {
            markMatched(letterID: leftID)
            session.selectedLeftID = nil
            session.selectedRightID = nil
            if session.isComplete {
                tracker.incrementSession()
            }
        } else {
            flashWrongPair(leftID: leftID, rightID: rightID)
        }
    }

    private func markMatched(letterID: String) {
        if let i = session.leftItems.firstIndex(where: { $0.letterID == letterID }) {
            session.leftItems[i].isMatched = true
        }
        if let i = session.rightItems.firstIndex(where: { $0.letterID == letterID }) {
            session.rightItems[i].isMatched = true
        }
        if let letter = store.lettersByID[letterID] {
            tracker.markMastered(letter)
            lastMatchedLetter = letter
        }
    }

    private func flashWrongPair(leftID: String, rightID: String) {
        // Flash only the two cards the user actually tapped, identified by
        // item UUID — the correct counterparts must not react at all.
        var flashing = Set<UUID>()
        if let left = session.leftItems.first(where: { $0.letterID == leftID }) {
            flashing.insert(left.id)
        }
        if let right = session.rightItems.first(where: { $0.letterID == rightID }) {
            flashing.insert(right.id)
        }
        session.flashingWrongItemIDs = flashing
        flashTask?.cancel()
        flashTask = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(600))
            self?.session.flashingWrongItemIDs = []
            self?.session.selectedLeftID = nil
            self?.session.selectedRightID = nil
            self?.flashTask = nil
        }
    }
}
