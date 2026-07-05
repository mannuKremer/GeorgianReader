import SwiftUI
import GeorgianCore

@main
struct GeorgianReaderMacApp: App {
    @State private var viewModel = FlashcardViewModel()

    var body: some Scene {
        MenuBarExtra("Georgian Reader", systemImage: "character.book.closed") {
            MenuBarView()
                .environment(viewModel)
        }
        .menuBarExtraStyle(.window)
    }
}
