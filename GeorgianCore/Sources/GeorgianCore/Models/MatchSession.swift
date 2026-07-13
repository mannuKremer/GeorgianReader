import Foundation

public struct MatchItem: Identifiable, Sendable {
    public let id: UUID
    public let letterID: String
    public let display: String
    public var isMatched: Bool

    public init(letterID: String, display: String, isMatched: Bool = false) {
        self.id = UUID()
        self.letterID = letterID
        self.display = display
        self.isMatched = isMatched
    }
}

public struct MatchSession: Sendable {
    public var leftItems: [MatchItem]
    public var rightItems: [MatchItem]
    public var selectedLeftID: String?
    public var selectedRightID: String?
    /// Keyed by MatchItem.id (not letterID) so a wrong guess flashes only
    /// the two tapped cards — never their correct counterparts.
    public var flashingWrongItemIDs: Set<UUID>

    public var isComplete: Bool { leftItems.allSatisfy { $0.isMatched } }

    public init(
        leftItems: [MatchItem] = [],
        rightItems: [MatchItem] = [],
        selectedLeftID: String? = nil,
        selectedRightID: String? = nil,
        flashingWrongItemIDs: Set<UUID> = []
    ) {
        self.leftItems = leftItems
        self.rightItems = rightItems
        self.selectedLeftID = selectedLeftID
        self.selectedRightID = selectedRightID
        self.flashingWrongItemIDs = flashingWrongItemIDs
    }
}
