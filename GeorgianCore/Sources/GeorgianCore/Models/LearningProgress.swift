import Foundation

public struct LearningProgress: Codable, Sendable {
    public var seenLetterIDs: Set<String>
    public var masteredLetterIDs: Set<String>
    public var totalSessionCount: Int
    public var lastStudiedDate: Date?

    public var masteryPercentage: Double {
        Double(masteredLetterIDs.count) / 33.0 * 100
    }

    public init(
        seenLetterIDs: Set<String> = [],
        masteredLetterIDs: Set<String> = [],
        totalSessionCount: Int = 0,
        lastStudiedDate: Date? = nil
    ) {
        self.seenLetterIDs = seenLetterIDs
        self.masteredLetterIDs = masteredLetterIDs
        self.totalSessionCount = totalSessionCount
        self.lastStudiedDate = lastStudiedDate
    }
}
