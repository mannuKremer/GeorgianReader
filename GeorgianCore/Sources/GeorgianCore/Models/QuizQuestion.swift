import Foundation

public struct QuizQuestion: Identifiable, Sendable {
    public let id: UUID
    public let letter: GeorgianLetter
    public let options: [String]
    public let correctRomanization: String

    public init(letter: GeorgianLetter, options: [String]) {
        self.id = UUID()
        self.letter = letter
        self.options = options
        self.correctRomanization = letter.romanization
    }

    public func isCorrect(_ choice: String) -> Bool {
        choice == correctRomanization
    }
}
