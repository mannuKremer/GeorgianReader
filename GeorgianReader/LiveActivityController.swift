import ActivityKit
import GeorgianCore

/// Starts, refreshes, and ends the Georgian letter Live Activity.
///
/// The Live Activity has no push server, so it does not rotate on its own: it is
/// started by the user (a toggle in the app) and refreshed to the current
/// 2-hour-slot letter whenever the app comes to the foreground. iOS auto-dismisses
/// it after several hours; that is expected, not a failure.
@MainActor
enum LiveActivityController {

    static var isRunning: Bool {
        !Activity<GeorgianActivityAttributes>.activities.isEmpty
    }

    static var areActivitiesEnabled: Bool {
        ActivityAuthorizationInfo().areActivitiesEnabled
    }

    /// Start the activity if the user has Live Activities enabled and none is running.
    static func start() {
        guard areActivitiesEnabled, !isRunning else { return }
        let state = GeorgianActivityAttributes.ContentState(
            letter: LetterStore.shared.currentSlotLetter()
        )
        do {
            _ = try Activity.request(
                attributes: GeorgianActivityAttributes(),
                content: ActivityContent(state: state, staleDate: nil)
            )
        } catch {
            // Starting can fail (e.g. too many activities); nothing the user needs to act on.
        }
    }

    /// Update any running activity to the current letter.
    static func refresh() async {
        guard isRunning else { return }
        let state = GeorgianActivityAttributes.ContentState(
            letter: LetterStore.shared.currentSlotLetter()
        )
        for activity in Activity<GeorgianActivityAttributes>.activities {
            await activity.update(ActivityContent(state: state, staleDate: nil))
        }
    }

    /// End every running activity immediately.
    static func stop() async {
        for activity in Activity<GeorgianActivityAttributes>.activities {
            await activity.end(nil, dismissalPolicy: .immediate)
        }
    }
}
