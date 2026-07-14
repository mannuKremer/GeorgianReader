import SwiftUI
import GeorgianCore

struct FlashcardView: View {
    @Environment(FlashcardViewModel.self) private var viewModel

    var body: some View {
        Group {
            if viewModel.session.isComplete {
                SessionCompleteView(viewModel: viewModel)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                VStack(spacing: 28) {
                    cardContent
                    actionButtons
                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
        }
        .padding()
        .onChange(of: viewModel.session.isRevealed) { _, revealed in
            if revealed, let letter = viewModel.session.currentLetter {
                SpeechService.shared.speak(letter: letter)
            }
        }
    }

    @ViewBuilder
    private var cardContent: some View {
        if let letter = viewModel.session.currentLetter {
            VStack(spacing: 16) {
                Text(letter.id)
                    .font(.system(size: 130, weight: .regular))
                    .foregroundStyle(.tint)
                    .minimumScaleFactor(0.5)
                    .frame(maxWidth: .infinity)
                    .frame(height: 230)
                    .practiceCard(cornerRadius: 28)

                if viewModel.session.isRevealed {
                    VStack(spacing: 8) {
                        HStack(spacing: 12) {
                            Text(letter.romanization)
                                .font(.largeTitle.bold())
                            Button {
                                SpeechService.shared.speak(letter: letter)
                            } label: {
                                Image(systemName: "speaker.wave.2.fill")
                                    .font(.title3)
                            }
                            .buttonStyle(.bordered)
                            .clipShape(Circle())
                        }
                        Text(letter.name)
                            .font(.title3)
                            .foregroundStyle(.secondary)
                        Divider()
                        Text(letter.exampleWord)
                            .font(.title2)
                        Text(letter.exampleTransliteration)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }
            .animation(.easeInOut(duration: 0.25), value: viewModel.session.isRevealed)
        }
    }

    @ViewBuilder
    private var actionButtons: some View {
        if viewModel.session.isRevealed {
            HStack(spacing: 24) {
                Button {
                    viewModel.markUnknown()
                } label: {
                    Label("Again", systemImage: "arrow.counterclockwise")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.orange)

                Button {
                    viewModel.markKnown()
                } label: {
                    Label("Got it", systemImage: "checkmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
            }
        } else {
            Button("Reveal") {
                viewModel.reveal()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
    }
}

private struct SessionCompleteView: View {
    let viewModel: FlashcardViewModel

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "star.fill")
                .font(.system(size: 60))
                .foregroundStyle(.yellow)

            Text("Session Complete!")
                .font(.title.bold())

            Text("\(Int(viewModel.progress.masteryPercentage))% of the alphabet mastered")
                .foregroundStyle(.secondary)

            Button("New Session") {
                viewModel.startSession()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
    }
}
