import SwiftUI
import GeorgianCore

@main
struct GeorgianReaderWatchApp: App {
    @State private var viewModel = FlashcardViewModel()

    var body: some Scene {
        WindowGroup {
            WatchRootView()
                .environment(viewModel)
        }
    }
}
