import Foundation
import Observation
import GeorgianCore

@MainActor
@Observable
final class MenuBarTicker {
    private(set) var current: GeorgianLetter

    // nonisolated(unsafe): timer is always created/invalidated on the main thread,
    // so this is safe even though deinit is nonisolated.
    nonisolated(unsafe) private var timer: Timer?

    init() {
        current = Self.letterForDate(Date())
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
            guard let self else { return }
            // Timer fires on RunLoop.main, so asserting MainActor isolation is correct.
            MainActor.assumeIsolated { self.tick() }
        }
    }

    deinit { timer?.invalidate() }

    private func tick() {
        let next = Self.letterForDate(Date())
        if next.id != current.id { current = next }
    }

    private static func letterForDate(_ date: Date) -> GeorgianLetter {
        let sequence = LetterStore.shared.frequencyOrdered
        let slot = Int(date.timeIntervalSince1970 / (2 * 3600))
        return sequence[slot % sequence.count]
    }
}
