import SwiftUI
import GeorgianCore

enum PracticeMode: String, CaseIterable {
    case flashcard = "Flashcard"
    case quiz = "Quiz"
    case match = "Match"
}

struct PracticeView: View {
    @State private var mode: PracticeMode = .flashcard

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Mode", selection: $mode) {
                    ForEach(PracticeMode.allCases, id: \.self) {
                        Text($0.rawValue).tag($0)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 8)

                Divider()
                    .padding(.top, 8)

                switch mode {
                case .flashcard: FlashcardView()
                case .quiz:      QuizView()
                case .match:     MatchView()
                }
            }
            .navigationTitle("Practice")
        }
    }
}

#Preview {
    PracticeView()
        .environment(FlashcardViewModel())
        .environment(QuizViewModel())
        .environment(MatchViewModel())
}
