import SwiftUI
import GeorgianCore

@main
struct GeorgianReaderApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @State private var flashcardVM = FlashcardViewModel()
    @State private var alphabetVM = AlphabetViewModel()
    @State private var quizVM = QuizViewModel()
    @State private var matchVM = MatchViewModel()

    var body: some Scene {
        WindowGroup {
            IOSRootView()
                .environment(flashcardVM)
                .environment(alphabetVM)
                .environment(quizVM)
                .environment(matchVM)
        }
        .onChange(of: scenePhase) { _, phase in
            // Keep a running Lock Screen activity in sync with the current
            // 2-hour-slot letter whenever the app comes to the foreground.
            if phase == .active {
                Task { await LiveActivityController.refresh() }
            }
        }
    }
}
