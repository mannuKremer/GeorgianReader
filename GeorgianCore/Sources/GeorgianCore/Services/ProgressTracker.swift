import Foundation
import Observation

@MainActor
@Observable
public final class ProgressTracker {
    public static let shared = ProgressTracker()

    public private(set) var progress: LearningProgress

    private let defaults: UserDefaults
    private let storageKey = "GeorgianCore.progress"

    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: "GeorgianCore.progress"),
           let saved = try? JSONDecoder().decode(LearningProgress.self, from: data) {
            self.progress = saved
        } else {
            self.progress = LearningProgress()
        }
    }

    public func markSeen(_ letter: GeorgianLetter) {
        progress.seenLetterIDs.insert(letter.id)
        save()
    }

    public func markMastered(_ letter: GeorgianLetter) {
        progress.seenLetterIDs.insert(letter.id)
        progress.masteredLetterIDs.insert(letter.id)
        save()
    }

    public func markUnknown(_ letter: GeorgianLetter) {
        progress.seenLetterIDs.insert(letter.id)
        progress.masteredLetterIDs.remove(letter.id)
        save()
    }

    public func incrementSession() {
        progress.totalSessionCount += 1
        progress.lastStudiedDate = Date()
        save()
    }

    public func resetProgress() {
        progress = LearningProgress()
        save()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(progress) {
            defaults.set(data, forKey: storageKey)
        }
    }
}
