import SwiftUI
import AVFoundation
import GeorgianCore

struct MenuBarView: View {
    @Environment(FlashcardViewModel.self) private var viewModel
    @Environment(MenuBarTicker.self) private var ticker
    @State private var synthesizer = AVSpeechSynthesizer()

    var body: some View {
        VStack(spacing: 0) {
            if viewModel.session.isComplete {
                completeContent
            } else {
                cardContent
            }

            Divider()

            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
            .buttonStyle(.plain)
            .padding(8)
        }
        .frame(width: 240)
        .onAppear { viewModel.showLetter(ticker.current) }
    }

    @ViewBuilder
    private var cardContent: some View {
        VStack(spacing: 12) {
            if let letter = viewModel.session.currentLetter {
                Text(letter.id)
                    .font(.system(size: 72, weight: .light))

                if viewModel.session.isRevealed {
                    VStack(spacing: 4) {
                        Text(letter.romanization)
                            .font(.title2.bold())
                        Text(letter.name)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(letter.exampleWord)
                            .font(.body)
                            .padding(.top, 2)
                        Text(letter.exampleTransliteration)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .transition(.opacity)
                }
            }

            if viewModel.session.isRevealed {
                HStack(spacing: 12) {
                    Button {
                        if let letter = viewModel.session.currentLetter {
                            speak(letter.id)
                        }
                    } label: {
                        Image(systemName: "speaker.wave.2")
                    }
                    .buttonStyle(.bordered)

                    Button("Again") { viewModel.markUnknown() }
                        .buttonStyle(.bordered)
                        .tint(.orange)

                    Button("Got it") { viewModel.markKnown() }
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                }
            } else {
                Button("Reveal") { viewModel.reveal() }
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding(16)
        .animation(.easeInOut(duration: 0.2), value: viewModel.session.isRevealed)
    }

    // Speak the Georgian glyph with the ka-GE voice, or stay silent if that
    // voice isn't installed — never the English romanization or an en-US voice.
    private func speak(_ text: String) {
        guard let voice = AVSpeechSynthesisVoice(language: "ka-GE") else { return }
        synthesizer.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = voice
        utterance.rate = 0.3
        synthesizer.speak(utterance)
    }

    private var completeContent: some View {
        VStack(spacing: 12) {
            Image(systemName: "star.fill")
                .font(.system(size: 32))
                .foregroundStyle(.yellow)
            Text("Session complete!")
                .font(.headline)
            Text("\(Int(viewModel.progress.masteryPercentage))% mastered")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Button("New session") { viewModel.startSession() }
                .buttonStyle(.borderedProminent)
        }
        .padding(16)
    }
}
