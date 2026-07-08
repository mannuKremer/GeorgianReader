import SwiftUI
import GeorgianCore

@main
struct GeorgianReaderMacApp: App {
    @State private var viewModel = FlashcardViewModel()
    @State private var ticker = MenuBarTicker()

    var body: some Scene {
        MenuBarExtra {
            MenuBarView()
                .environment(viewModel)
                .environment(ticker)
        } label: {
            Text("\(ticker.current.id)  \(ticker.current.romanization)")
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(.black)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color.white)
                )
        }
        .menuBarExtraStyle(.window)
    }
}
