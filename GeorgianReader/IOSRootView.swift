import SwiftUI
import GeorgianCore

struct IOSRootView: View {
    private enum Tab {
        case practice, alphabet, progress
    }

    @Environment(AlphabetViewModel.self) private var alphabetViewModel
    @State private var selectedTab: Tab = .practice

    var body: some View {
        TabView(selection: $selectedTab) {
            PracticeView()
                .tabItem { Label("Practice", systemImage: "rectangle.stack") }
                .tag(Tab.practice)

            AlphabetBrowserView()
                .tabItem { Label("Alphabet", systemImage: "character") }
                .tag(Tab.alphabet)

            ProgressStatsView()
                .tabItem { Label("Progress", systemImage: "chart.bar") }
                .tag(Tab.progress)
        }
        .onOpenURL { url in
            // georgiareader://letter?id=ბ — sent by the home screen widget.
            guard url.scheme == "georgiareader",
                  url.host() == "letter",
                  let id = URLComponents(url: url, resolvingAgainstBaseURL: false)?
                      .queryItems?.first(where: { $0.name == "id" })?.value,
                  let letter = LetterStore.shared.lettersByID[id]
            else { return }
            selectedTab = .alphabet
            alphabetViewModel.selectLetter(letter)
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
