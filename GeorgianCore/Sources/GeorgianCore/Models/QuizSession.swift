public struct QuizSession: Sendable {
    public var queue: [QuizQuestion]
    public var currentIndex: Int
    public var correctCount: Int

    public var currentQuestion: QuizQuestion? {
        guard currentIndex < queue.count else { return nil }
        return queue[currentIndex]
    }

    public var isComplete: Bool { currentIndex >= queue.count }
    public var totalCount: Int { queue.count }

    public init(queue: [QuizQuestion] = [], currentIndex: Int = 0, correctCount: Int = 0) {
        self.queue = queue
        self.currentIndex = currentIndex
        self.correctCount = correctCount
    }
}
