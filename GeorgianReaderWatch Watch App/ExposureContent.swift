import Foundation

struct ExposureItem: Identifiable {
    let id = UUID()
    let georgian: String
    let romanization: String
    let context: String
    let isWord: Bool
}

enum ExposureContent {
    static let startingSet: [ExposureItem] = letters + batumiWords

    // All 33 letters in frequency order (product bible curriculum sequence)
    static let letters: [ExposureItem] = [
        ExposureItem(georgian: "ა", romanization: "a",   context: "Ani — most common vowel",      isWord: false),
        ExposureItem(georgian: "ე", romanization: "e",   context: "Eni — second vowel",            isWord: false),
        ExposureItem(georgian: "ი", romanization: "i",   context: "Ini — third vowel",             isWord: false),
        ExposureItem(georgian: "ო", romanization: "o",   context: "Oni — fourth vowel",            isWord: false),
        ExposureItem(georgian: "ნ", romanization: "n",   context: "Nari — very common consonant",  isWord: false),
        ExposureItem(georgian: "რ", romanization: "r",   context: "Rae — as in რძე (milk)",        isWord: false),
        ExposureItem(georgian: "ს", romanization: "s",   context: "Sani — as in სახლი (house)",    isWord: false),
        ExposureItem(georgian: "თ", romanization: "t",   context: "Tani — as in თბილისი",          isWord: false),
        ExposureItem(georgian: "ლ", romanization: "l",   context: "Lasi — as in ლომი (lion)",      isWord: false),
        ExposureItem(georgian: "მ", romanization: "m",   context: "Mani — as in მამა (father)",    isWord: false),
        ExposureItem(georgian: "უ", romanization: "u",   context: "Uni — fifth vowel",             isWord: false),
        ExposureItem(georgian: "კ", romanization: "k'",  context: "K'ani — ejective k",            isWord: false),
        ExposureItem(georgian: "გ", romanization: "g",   context: "Gani — as in გამარჯობა",        isWord: false),
        ExposureItem(georgian: "ვ", romanization: "v",   context: "Vini — as in ვარდი (rose)",     isWord: false),
        ExposureItem(georgian: "დ", romanization: "d",   context: "Doni — as in დედა (mother)",    isWord: false),
        ExposureItem(georgian: "ბ", romanization: "b",   context: "Bani — as in ბათუმი",           isWord: false),
        ExposureItem(georgian: "შ", romanization: "sh",  context: "Shini — as in შვილი (child)",   isWord: false),
        ExposureItem(georgian: "ხ", romanization: "kh",  context: "Khani — as in ხე (tree)",       isWord: false),
        ExposureItem(georgian: "ფ", romanization: "ph",  context: "Pari — as in ფული (money)",     isWord: false),
        ExposureItem(georgian: "ც", romanization: "ts",  context: "Tsani — as in ცეცხლი (fire)",  isWord: false),
        ExposureItem(georgian: "ჩ", romanization: "ch",  context: "Chini — as in ჩიტი (bird)",    isWord: false),
        ExposureItem(georgian: "წ", romanization: "ts'", context: "Ts'ili — ejective ts",          isWord: false),
        ExposureItem(georgian: "ტ", romanization: "t'",  context: "T'ari — ejective t",            isWord: false),
        ExposureItem(georgian: "ჯ", romanization: "j",   context: "Jani — as in ჯარი (army)",     isWord: false),
        ExposureItem(georgian: "ქ", romanization: "k",   context: "Kani — as in ქალი (woman)",    isWord: false),
        ExposureItem(georgian: "ყ", romanization: "q'",  context: "Q'ari — uvular ejective",       isWord: false),
        ExposureItem(georgian: "ძ", romanization: "dz",  context: "Dzili — as in ძაღლი (dog)",    isWord: false),
        ExposureItem(georgian: "ჭ", romanization: "ch'", context: "Ch'ari — ejective ch",          isWord: false),
        ExposureItem(georgian: "ღ", romanization: "gh",  context: "Ghani — as in ღვინო (wine)",   isWord: false),
        ExposureItem(georgian: "ზ", romanization: "z",   context: "Zeni — as in ზღვა (sea)",      isWord: false),
        ExposureItem(georgian: "ჰ", romanization: "h",   context: "Hae — as in ჰაერი (air)",      isWord: false),
        ExposureItem(georgian: "ჟ", romanization: "zh",  context: "Zhani — like French j",         isWord: false),
        ExposureItem(georgian: "პ", romanization: "p'",  context: "P'ari — ejective p",            isWord: false),
    ]

    static let batumiWords: [ExposureItem] = [
        ExposureItem(georgian: "ბათუმი",    romanization: "Ba · tu · mi",      context: "Your city",              isWord: true),
        ExposureItem(georgian: "ბულვარი",   romanization: "Bul · va · ri",     context: "The seafront boulevard", isWord: true),
        ExposureItem(georgian: "კაფე",      romanization: "Ka · fe",           context: "Café",                   isWord: true),
        ExposureItem(georgian: "ღვინო",     romanization: "Ghvi · no",         context: "Wine",                   isWord: true),
        ExposureItem(georgian: "გამარჯობა", romanization: "Ga · mar · jo · ba", context: "Hello",                 isWord: true),
    ]
}
