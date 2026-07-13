import SwiftUI
import GeorgianCore

struct AlphabetBrowserView: View {
    @Environment(AlphabetViewModel.self) private var viewModel

    private let columns = [GridItem(.adaptive(minimum: 80))]

    var body: some View {
        @Bindable var vm = viewModel
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(viewModel.letters) { letter in
                        LetterCell(letter: letter, viewModel: viewModel)
                    }
                }
                .padding()
            }
            .navigationTitle("Alphabet")
            .sheet(item: $vm.selectedLetter) { letter in
                LetterDetailView(letter: letter, viewModel: viewModel)
                    .presentationDetents([.medium])
            }
        }
    }
}

private struct LetterCell: View {
    let letter: GeorgianLetter
    let viewModel: AlphabetViewModel

    var body: some View {
        Button {
            viewModel.selectLetter(letter)
        } label: {
            VStack(spacing: 4) {
                Text(letter.id)
                    .font(.system(size: 36))
                Text(letter.romanization)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .frame(width: 70, height: 70)
            .background(background, in: RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(borderColor, lineWidth: viewModel.isMastered(letter) ? 2 : 0)
            )
        }
        .buttonStyle(.plain)
    }

    private var background: Color {
        if viewModel.isMastered(letter) { return .green.opacity(0.15) }
        if viewModel.isSeen(letter) { return .orange.opacity(0.1) }
        return Color(.secondarySystemBackground)
    }

    private var borderColor: Color {
        viewModel.isMastered(letter) ? .green : .clear
    }
}

private struct LetterDetailView: View {
    let letter: GeorgianLetter
    let viewModel: AlphabetViewModel

    var body: some View {
        VStack(spacing: 20) {
            Text(letter.id)
                .font(.system(size: 100, weight: .light))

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
            }

            Divider()

            VStack(spacing: 6) {
                Text("Example")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                    .textCase(.uppercase)
                Text(letter.exampleWord)
                    .font(.title2)
                Text(letter.exampleTransliteration)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if viewModel.isMastered(letter) {
                Label("Mastered", systemImage: "checkmark.seal.fill")
                    .foregroundStyle(.green)
            }
        }
        .padding(32)
        .onAppear {
            SpeechService.shared.speak(letter: letter)
        }
    }
}
