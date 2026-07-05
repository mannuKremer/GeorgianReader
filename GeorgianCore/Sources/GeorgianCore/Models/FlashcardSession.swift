public struct FlashcardSession: Sendable {
    public var queue: [GeorgianLetter]
    public var currentIndex: Int
    public var isRevealed: Bool

    public var currentLetter: GeorgianLetter? {
        guard currentIndex < queue.count else { return nil }
        return queue[currentIndex]
    }

    public var isComplete: Bool {
        currentIndex >= queue.count
    }

    public init(queue: [GeorgianLetter] = [], currentIndex: Int = 0, isRevealed: Bool = false) {
        self.queue = queue
        self.currentIndex = currentIndex
        self.isRevealed = isRevealed
    }
}
