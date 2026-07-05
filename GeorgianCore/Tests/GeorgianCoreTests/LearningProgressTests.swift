import Testing
@testable import GeorgianCore

@Suite("LearningProgress")
struct LearningProgressTests {
    @Test("mastery percentage is 0 at start")
    func initialMastery() {
        let progress = LearningProgress()
        #expect(progress.masteryPercentage == 0)
    }

    @Test("mastery percentage reaches 100 when all 33 mastered")
    func fullMastery() {
        let store = LetterStore()
        var progress = LearningProgress()
        progress.masteredLetterIDs = Set(store.allLetters.map(\.id))
        #expect(progress.masteryPercentage == 100)
    }

    @Test("mastery percentage is proportional")
    func partialMastery() {
        var progress = LearningProgress()
        progress.masteredLetterIDs = ["ა", "ბ", "გ"]
        let expected = 3.0 / 33.0 * 100
        #expect(abs(progress.masteryPercentage - expected) < 0.001)
    }
}
