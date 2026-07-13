import Observation

public enum QuizAnswerState: Sendable, Equatable {
    /// Still answering. Wrong attempts stay visible and disabled; the user keeps trying.
    case answering(wrongAttempts: Set<String>)
    /// The correct option was chosen. `firstTry` drives scoring and mastery.
    case correct(firstTry: Bool)

    public static let unanswered = QuizAnswerState.answering(wrongAttempts: [])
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
        guard case .answering(let wrongAttempts) = answerState,
              let question = session.currentQuestion,
              !wrongAttempts.contains(romanization) else { return }

        if question.isCorrect(romanization) {
            let firstTry = wrongAttempts.isEmpty
            answerState = .correct(firstTry: firstTry)
            if firstTry {
                session.correctCount += 1
                tracker.markMastered(question.letter)
            }
            advanceTask = Task { [weak self] in
                try? await Task.sleep(for: .milliseconds(1000))
                self?.advance()
            }
        } else {
            // Seen but not known — demote once, on the first miss.
            if wrongAttempts.isEmpty {
                tracker.markUnknown(question.letter)
            }
            answerState = .answering(wrongAttempts: wrongAttempts.union([romanization]))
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
