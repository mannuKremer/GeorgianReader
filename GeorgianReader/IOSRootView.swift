import SwiftUI
import GeorgianCore

struct IOSRootView: View {
    var body: some View {
        TabView {
            PracticeView()
                .tabItem { Label("Practice", systemImage: "rectangle.stack") }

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
        .environment(QuizViewModel())
        .environment(MatchViewModel())
}
