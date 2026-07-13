import SwiftUI
import AVFoundation
import WatchKit

struct ContentView: View {
    private let items = ExposureContent.startingSet
    @State private var currentIndex = 0
    @State private var showRomanization = false
    @State private var synthesizer = AVSpeechSynthesizer()

    private var item: ExposureItem { items[currentIndex] }

    var body: some View {
        VStack(spacing: 0) {
            progressLabel
                .padding(.bottom, 6)

            Spacer()

            georgianText
            romanizationBlock
            contextLabel

            Spacer()

            bottomButtons
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .onOpenURL { url in
            guard let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
                  let itemParam = components.queryItems?.first(where: { $0.name == "item" })?.value,
                  let idx = items.firstIndex(where: { $0.georgian == itemParam })
            else { return }
            currentIndex = idx
            showRomanization = false
        }
        .onChange(of: currentIndex) {
            showRomanization = false
        }
    }

    // MARK: Subviews

    private var progressLabel: some View {
        Text("\(currentIndex + 1) / \(items.count)")
            .font(.caption2)
            .foregroundStyle(.tertiary)
            .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private var georgianText: some View {
        Text(item.georgian)
            .font(.system(size: item.isWord ? 28 : 52, weight: .light))
            .minimumScaleFactor(0.5)
            .lineLimit(1)
            .frame(maxWidth: .infinity)
            .padding(.bottom, 4)
    }

    private var romanizationBlock: some View {
        Group {
            if showRomanization {
                Text(item.romanization)
                    .font(item.isWord ? .body : .headline)
                    .transition(.opacity)
            } else {
                Text("tap to reveal")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showRomanization)
        .frame(maxWidth: .infinity)
        .onTapGesture { showRomanization = true }
    }

    private var contextLabel: some View {
        Group {
            if showRomanization {
                Text(item.context)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .transition(.opacity)
                    .padding(.top, 2)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showRomanization)
        .frame(maxWidth: .infinity)
    }

    private var bottomButtons: some View {
        HStack(spacing: 12) {
            Button {
                speak(item.georgian)
            } label: {
                Image(systemName: "speaker.wave.2")
                    .font(.caption)
            }
            .buttonStyle(.bordered)
            .tint(.blue)

            Button {
                advance()
            } label: {
                HStack(spacing: 4) {
                    Text("Next")
                    Image(systemName: "chevron.right")
                }
                .font(.caption.bold())
            }
            .buttonStyle(.borderedProminent)
            .frame(maxWidth: .infinity)
        }
        .padding(.top, 6)
    }

    // MARK: Actions

    private func advance() {
        WKInterfaceDevice.current().play(.click)
        withAnimation {
            currentIndex = (currentIndex + 1) % items.count
        }
    }

    // Speak the Georgian text with the ka-GE voice, or stay silent if that
    // voice isn't installed — never fall back to an English voice.
    private func speak(_ text: String) {
        guard let voice = AVSpeechSynthesisVoice(language: "ka-GE") else { return }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = voice
        utterance.rate = 0.4
        synthesizer.speak(utterance)
    }
}

#Preview {
    ContentView()
}
