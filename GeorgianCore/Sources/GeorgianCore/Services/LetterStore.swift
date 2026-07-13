import Foundation

public final class LetterStore: Sendable {
    public static let shared = LetterStore()

    public let allLetters: [GeorgianLetter]
    public let lettersByID: [String: GeorgianLetter]
    public let frequencyOrdered: [GeorgianLetter]

    public init() {
        let letters: [GeorgianLetter] = [
            GeorgianLetter(id: "ა", romanization: "a",  name: "Ani",    position: 1,  exampleWord: "ათი",      exampleTransliteration: "ati (ten)"),
            GeorgianLetter(id: "ბ", romanization: "b",  name: "Bani",   position: 2,  exampleWord: "ბავშვი",   exampleTransliteration: "bavshvi (child)"),
            GeorgianLetter(id: "გ", romanization: "g",  name: "Gani",   position: 3,  exampleWord: "გული",     exampleTransliteration: "guli (heart)"),
            GeorgianLetter(id: "დ", romanization: "d",  name: "Doni",   position: 4,  exampleWord: "დედა",     exampleTransliteration: "deda (mother)"),
            GeorgianLetter(id: "ე", romanization: "e",  name: "Eni",    position: 5,  exampleWord: "ეზო",      exampleTransliteration: "ezo (yard)"),
            GeorgianLetter(id: "ვ", romanization: "v",  name: "Vini",   position: 6,  exampleWord: "ვარდი",    exampleTransliteration: "vardi (rose)"),
            GeorgianLetter(id: "ზ", romanization: "z",  name: "Zeni",   position: 7,  exampleWord: "ზღვა",     exampleTransliteration: "zghva (sea)"),
            GeorgianLetter(id: "თ", romanization: "t",  name: "Tani",   position: 8,  exampleWord: "თბილისი",  exampleTransliteration: "Tbilisi (capital)"),
            GeorgianLetter(id: "ი", romanization: "i",  name: "Ini",    position: 9,  exampleWord: "ივლისი",   exampleTransliteration: "ivlisi (July)"),
            GeorgianLetter(id: "კ", romanization: "k'", name: "K'ani",  position: 10, exampleWord: "კაცი",     exampleTransliteration: "k'atsi (man)"),
            GeorgianLetter(id: "ლ", romanization: "l",  name: "Lasi",   position: 11, exampleWord: "ლომი",     exampleTransliteration: "lomi (lion)"),
            GeorgianLetter(id: "მ", romanization: "m",  name: "Mani",   position: 12, exampleWord: "მამა",     exampleTransliteration: "mama (father)"),
            GeorgianLetter(id: "ნ", romanization: "n",  name: "Nari",   position: 13, exampleWord: "ნიავი",    exampleTransliteration: "niavi (breeze)"),
            GeorgianLetter(id: "ო", romanization: "o",  name: "Oni",    position: 14, exampleWord: "ოქრო",     exampleTransliteration: "okro (gold)"),
            GeorgianLetter(id: "პ", romanization: "p'", name: "P'ari",  position: 15, exampleWord: "პური",     exampleTransliteration: "p'uri (bread)"),
            GeorgianLetter(id: "ჟ", romanization: "zh", name: "Zhani",  position: 16, exampleWord: "ჟურნალი",  exampleTransliteration: "zhurnali (magazine)"),
            GeorgianLetter(id: "რ", romanization: "r",  name: "Rae",    position: 17, exampleWord: "რძე",      exampleTransliteration: "rdze (milk)"),
            GeorgianLetter(id: "ს", romanization: "s",  name: "Sani",   position: 18, exampleWord: "სახლი",    exampleTransliteration: "sakhli (house)"),
            GeorgianLetter(id: "ტ", romanization: "t'", name: "T'ari",  position: 19, exampleWord: "ტყე",      exampleTransliteration: "t'qe (forest)"),
            GeorgianLetter(id: "უ", romanization: "u",  name: "Uni",    position: 20, exampleWord: "უბანი",    exampleTransliteration: "ubani (neighborhood)"),
            GeorgianLetter(id: "ფ", romanization: "ph", name: "Pari",   position: 21, exampleWord: "ფული",     exampleTransliteration: "phuli (money)"),
            GeorgianLetter(id: "ქ", romanization: "k",  name: "Kani",   position: 22, exampleWord: "ქალი",     exampleTransliteration: "kali (woman)"),
            GeorgianLetter(id: "ღ", romanization: "gh", name: "Ghani",  position: 23, exampleWord: "ღვინო",    exampleTransliteration: "ghvino (wine)"),
            GeorgianLetter(id: "ყ", romanization: "q'", name: "Q'ari",  position: 24, exampleWord: "ყური",     exampleTransliteration: "q'uri (ear)"),
            GeorgianLetter(id: "შ", romanization: "sh", name: "Shini",  position: 25, exampleWord: "შვილი",    exampleTransliteration: "shvili (child/son)"),
            GeorgianLetter(id: "ჩ", romanization: "ch", name: "Chini",  position: 26, exampleWord: "ჩიტი",     exampleTransliteration: "chiti (bird)"),
            GeorgianLetter(id: "ც", romanization: "ts", name: "Tsani",  position: 27, exampleWord: "ცეცხლი",   exampleTransliteration: "tsetskhli (fire)"),
            GeorgianLetter(id: "ძ", romanization: "dz", name: "Dzili",  position: 28, exampleWord: "ძაღლი",    exampleTransliteration: "dzaghli (dog)"),
            GeorgianLetter(id: "წ", romanization: "ts'",name: "Ts'ili", position: 29, exampleWord: "წყალი",    exampleTransliteration: "ts'q'ali (water)"),
            GeorgianLetter(id: "ჭ", romanization: "ch'",name: "Ch'ari", position: 30, exampleWord: "ჭამა",     exampleTransliteration: "ch'ama (to eat)"),
            GeorgianLetter(id: "ხ", romanization: "kh", name: "Khani",  position: 31, exampleWord: "ხე",       exampleTransliteration: "khe (tree)"),
            GeorgianLetter(id: "ჯ", romanization: "j",  name: "Jani",   position: 32, exampleWord: "ჯარი",     exampleTransliteration: "jari (army)"),
            GeorgianLetter(id: "ჰ", romanization: "h",  name: "Hae",    position: 33, exampleWord: "ჰაერი",    exampleTransliteration: "haeri (air)"),
        ]
        let byID = Dictionary(uniqueKeysWithValues: letters.map { ($0.id, $0) })
        self.allLetters = letters
        self.lettersByID = byID

        let frequencyIDs = ["ა","ე","ი","ო","ნ","რ","ს","თ","ლ","მ","უ","კ","გ","ვ","დ",
                            "ბ","შ","ხ","ფ","ც","ჩ","წ","ტ","ჯ","ქ","ყ","ძ","ჭ","ღ","ზ","ჰ","ჟ","პ"]
        self.frequencyOrdered = frequencyIDs.compactMap { byID[$0] }
    }

    public func randomSubset(count: Int, excluding excluded: Set<String> = []) -> [GeorgianLetter] {
        let candidates = allLetters.filter { !excluded.contains($0.id) }
        let pool = candidates.isEmpty ? allLetters : candidates
        return Array(pool.shuffled().prefix(count))
    }

    /// The frequency-ordered letter for a given moment, cycling every `interval`
    /// seconds on the epoch clock. Single source of truth for the ambient
    /// rotation shared by the widget, the Live Activity, and (conceptually) the
    /// Mac menu bar and Watch complication.
    public func currentSlotLetter(at date: Date = Date(), interval: TimeInterval = 2 * 3600) -> GeorgianLetter {
        let count = frequencyOrdered.count
        let slot = Int(date.timeIntervalSince1970 / interval)
        return frequencyOrdered[((slot % count) + count) % count]
    }
}
