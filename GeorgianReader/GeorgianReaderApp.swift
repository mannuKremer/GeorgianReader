import SwiftUI
import GeorgianCore

@main
struct GeorgianReaderApp: App {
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
    }
}
