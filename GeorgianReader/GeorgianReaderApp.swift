import SwiftUI
import GeorgianCore

@main
struct GeorgianReaderApp: App {
    @State private var flashcardVM = FlashcardViewModel()
    @State private var alphabetVM = AlphabetViewModel()

    var body: some Scene {
        WindowGroup {
            IOSRootView()
                .environment(flashcardVM)
                .environment(alphabetVM)
        }
    }
}
