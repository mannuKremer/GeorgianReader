import Observation

public enum QuizAnswerState: Sendable, Equatable {
    case unanswered
    case answered(chosen: String)
}

@MainActor
@Observable
public final class QuizViewModel {
    public var session: QuizSession = QuizSession()
    public var answerState: QuizAnswerState = .unanswered

    private var advanceTask: Task<Void, Never>?
    private let store: LetterStore
    private let tracker: ProgressTracker

    public init(store: LetterStore = .shared, tracker: ProgressTracker = .shared) {
        self.store = store
        self.tracker = tracker
        startSession()
    }

    public var progress: LearningProgress { tracker.progress }

    public func startSession(letterCount: Int = 10) {
        advanceTask?.cancel()
        advanceTask = nil
        let letters = store.randomSubset(count: letterCount, excluding: tracker.progress.masteredLetterIDs)
        let questions = letters.map { letter in
            QuizQuestion(letter: letter, options: makeOptions(for: letter))
        }
        session = QuizSession(queue: questions)
        answerState = .unanswered
    }

    public func selectOption(_ romanization: String) {
        guard answerState == .unanswered, let question = session.currentQuestion else { return }
        answerState = .answered(chosen: romanization)
        if question.isCorrect(romanization) {
            session.correctCount += 1
            tracker.markMastered(question.letter)
        } else {
            tracker.markUnknown(question.letter)
        }
        advanceTask = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(800))
            self?.advance()
        }
    }

    private func advance() {
        session.currentIndex += 1
        answerState = .unanswered
        advanceTask = nil
        if session.isComplete {
            tracker.incrementSession()
        }
    }

    private func makeOptions(for letter: GeorgianLetter) -> [String] {
        let distractors = store.allLetters
            .filter { $0.id != letter.id }
            .shuffled()
            .prefix(3)
            .map { $0.romanization }
        return ([letter.romanization] + distractors).shuffled()
    }
}
