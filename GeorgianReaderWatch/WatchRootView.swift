import SwiftUI
import GeorgianCore

struct WatchRootView: View {
    @Environment(FlashcardViewModel.self) private var viewModel

    var body: some View {
        if viewModel.session.isComplete {
            watchCompleteView
        } else {
            watchCardView
        }
    }

    private var watchCardView: some View {
        VStack(spacing: 8) {
            if let letter = viewModel.session.currentLetter {
                Text(letter.id)
                    .font(.system(size: 52, weight: .light))

                if viewModel.session.isRevealed {
                    Text(letter.romanization)
                        .font(.headline)
                    Text(letter.name)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            if viewModel.session.isRevealed {
                HStack(spacing: 8) {
                    Button {
                        viewModel.markUnknown()
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .tint(.orange)

                    Button {
                        viewModel.markKnown()
                    } label: {
                        Image(systemName: "checkmark")
                    }
                    .tint(.green)
                }
                .buttonStyle(.bordered)
            } else {
                Button("Reveal") {
                    viewModel.reveal()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.session.isRevealed)
        .onAppear { viewModel.startSession(letterCount: 5) }
    }

    private var watchCompleteView: some View {
        VStack(spacing: 12) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 36))
                .foregroundStyle(.green)
            Text("Done!")
                .font(.headline)
            Button("Again") {
                viewModel.startSession(letterCount: 5)
            }
        }
    }
}
