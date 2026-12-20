import Foundation
import Testing
@testable import GeorgianCore

@Suite("LetterStore")
struct LetterStoreTests {
    let store = LetterStore()

    @Test("contains all 33 letters")
    func allLettersCount() {
        #expect(store.allLetters.count == 33)
    }

    @Test("letters have unique positions 1–33")
    func uniquePositions() {
        let positions = Set(store.allLetters.map(\.position))
        #expect(positions == Set(1...33))
    }

    @Test("lettersByID lookup matches allLetters")
    func lookupConsistency() {
        for letter in store.allLetters {
            #expect(store.lettersByID[letter.id] == letter)
        }
    }

    @Test("randomSubset returns at most requested count")
    func randomSubsetCount() {
        let subset = store.randomSubset(count: 5)
        #expect(subset.count == 5)
    }

    @Test("randomSubset excludes specified letters")
    func randomSubsetExclusion() {
        let excluded = Set(store.allLetters.prefix(30).map(\.id))
        let subset = store.randomSubset(count: 5, excluding: excluded)
        #expect(subset.allSatisfy { !excluded.contains($0.id) })
    }

    @Test("randomSubset falls back to full list when all excluded")
    func randomSubsetFallback() {
        let allIDs = Set(store.allLetters.map(\.id))
        let subset = store.randomSubset(count: 5, excluding: allIDs)
        #expect(subset.count == 5)
    }

    @Test("frequency order covers all 33 letters once, starting with the vowels")
    func frequencyOrder() {
        let ids = store.frequencyOrdered.map(\.id)
        #expect(ids.count == 33)
        #expect(Set(ids) == Set(store.allLetters.map(\.id)))
        #expect(Array(ids.prefix(4)) == ["ა", "ე", "ი", "ო"])
    }

    @Test("the slot letter follows the frequency order and repeats every 33 slots")
    func slotRotation() {
        let interval: TimeInterval = 2 * 3600
        for slot in 0..<66 {
            let date = Date(timeIntervalSince1970: TimeInterval(slot) * interval + 60)
            let expected = store.frequencyOrdered[slot % 33]
            #expect(store.currentSlotLetter(at: date, interval: interval) == expected)
        }
    }
}
