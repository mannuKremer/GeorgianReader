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

    static let letters: [ExposureItem] = [
        ExposureItem(georgian: "ა", romanization: "a",  context: "Ani — most common vowel",   isWord: false),
        ExposureItem(georgian: "ე", romanization: "e",  context: "Eni — second vowel",         isWord: false),
        ExposureItem(georgian: "ი", romanization: "i",  context: "Ini — third vowel",          isWord: false),
        ExposureItem(georgian: "ო", romanization: "o",  context: "Oni — fourth vowel",         isWord: false),
        ExposureItem(georgian: "ბ", romanization: "b",  context: "Bani — as in ბათუმი",        isWord: false),
        ExposureItem(georgian: "გ", romanization: "g",  context: "Gani — as in გამარჯობა",     isWord: false),
        ExposureItem(georgian: "დ", romanization: "d",  context: "Doni — as in დედა (mother)", isWord: false),
        ExposureItem(georgian: "მ", romanization: "m",  context: "Mani — as in მამა (father)", isWord: false),
        ExposureItem(georgian: "ნ", romanization: "n",  context: "Nari — very common",         isWord: false),
        ExposureItem(georgian: "თ", romanization: "t",  context: "Tani — as in თბილისი",       isWord: false),
    ]

    static let batumiWords: [ExposureItem] = [
        ExposureItem(georgian: "ბათუმი",    romanization: "Ba · tu · mi",      context: "Your city",         isWord: true),
        ExposureItem(georgian: "ბულვარი",   romanization: "Bul · va · ri",     context: "The seafront boulevard", isWord: true),
        ExposureItem(georgian: "კაფე",      romanization: "Ka · fe",           context: "Café",              isWord: true),
        ExposureItem(georgian: "ღვინო",     romanization: "Ghvi · no",         context: "Wine",              isWord: true),
        ExposureItem(georgian: "გამარჯობა", romanization: "Ga · mar · jo · ba", context: "Hello",            isWord: true),
    ]
}
