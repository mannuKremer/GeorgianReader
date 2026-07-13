#if os(iOS)
import ActivityKit

/// Attributes for the Lock Screen / Dynamic Island Live Activity that shows the
/// current Georgian letter. Shared between the app (which starts and updates the
/// activity) and the widget extension (which renders it). iOS-only: Live
/// Activities don't exist on watchOS/macOS, and ActivityAttributes is
/// unavailable there even though the module imports.
public struct GeorgianActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        public var letter: GeorgianLetter

        public init(letter: GeorgianLetter) {
            self.letter = letter
        }
    }

    public init() {}
}
#endif
