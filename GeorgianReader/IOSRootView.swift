import SwiftUI
import GeorgianCore

struct IOSRootView: View {
    var body: some View {
        TabView {
            FlashcardView()
                .tabItem { Label("Flashcard", systemImage: "rectangle.stack") }

            AlphabetBrowserView()
                .tabItem { Label("Alphabet", systemImage: "character") }

            ProgressStatsView()
                .tabItem { Label("Progress", systemImage: "chart.bar") }
        }
    }
}

#Preview {
    IOSRootView()
        .environment(FlashcardViewModel())
        .environment(AlphabetViewModel())
}
