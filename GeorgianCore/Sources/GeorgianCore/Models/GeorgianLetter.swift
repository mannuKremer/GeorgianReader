public struct GeorgianLetter: Identifiable, Hashable, Codable, Sendable {
    public let id: String
    public let romanization: String
    public let name: String
    public let position: Int
    public let exampleWord: String
    public let exampleTransliteration: String

    public init(
        id: String,
        romanization: String,
        name: String,
        position: Int,
        exampleWord: String,
        exampleTransliteration: String
    ) {
        self.id = id
        self.romanization = romanization
        self.name = name
        self.position = position
        self.exampleWord = exampleWord
        self.exampleTransliteration = exampleTransliteration
    }
}
