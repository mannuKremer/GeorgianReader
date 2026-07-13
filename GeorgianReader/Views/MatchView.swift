import SwiftUI
import GeorgianCore

struct MatchView: View {
    @Environment(MatchViewModel.self) private var viewModel

    var body: some View {
        VStack(spacing: 24) {
            if viewModel.session.isComplete {
                MatchCompleteView(viewModel: viewModel)
            } else {
                Text("Tap a letter, then its sound")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                HStack(alignment: .top, spacing: 16) {
                    VStack(spacing: 10) {
                        ForEach(viewModel.session.leftItems) { item in
                            MatchCard(
                                item: item,
                                state: cardState(for: item, isLeft: true)
                            ) {
                                viewModel.selectLeft(item)
                            }
                        }
                    }

                    VStack(spacing: 10) {
                        ForEach(viewModel.session.rightItems) { item in
                            MatchCard(
                                item: item,
                                state: cardState(for: item, isLeft: false)
                            ) {
                                viewModel.selectRight(item)
                            }
                        }
                    }
                }
            }
        }
        .padding()
        .sensoryFeedback(trigger: viewModel.session.flashingWrongItemIDs) { _, newIDs in
            newIDs.isEmpty ? nil : .error
        }
        .sensoryFeedback(trigger: viewModel.lastMatchedLetter) { _, matched in
            matched != nil ? .impact(weight: .light) : nil
        }
        .onChange(of: viewModel.lastMatchedLetter) { _, matched in
            if let matched {
                SpeechService.shared.speak(letter: matched)
            }
        }
    }

    private func cardState(for item: MatchItem, isLeft: Bool) -> MatchCardState {
        if item.isMatched { return .matched }
        if viewModel.session.flashingWrongItemIDs.contains(item.id) { return .flashWrong }
        let selectedID = isLeft ? viewModel.session.selectedLeftID : viewModel.session.selectedRightID
        if selectedID == item.letterID { return .selected }
        return .idle
    }
}

private enum MatchCardState: Equatable {
    case idle, selected, matched, flashWrong
}

private struct MatchCard: View {
    let item: MatchItem
    let state: MatchCardState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(item.display)
                .font(.title2)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(backgroundColor, in: RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .strokeBorder(borderColor, lineWidth: state == .selected || state == .matched ? 2 : 0)
                )
        }
        .buttonStyle(.plain)
        .disabled(state == .matched || state == .flashWrong)
        .animation(.easeInOut(duration: 0.2), value: state)
    }

    private var backgroundColor: Color {
        switch state {
        case .idle, .selected: return Color(.secondarySystemBackground)
        case .matched:         return .green.opacity(0.15)
        case .flashWrong:      return .red.opacity(0.15)
        }
    }

    private var borderColor: Color {
        switch state {
        case .selected:  return .accentColor
        case .matched:   return .green
        default:         return .clear
        }
    }
}

private struct MatchCompleteView: View {
    let viewModel: MatchViewModel

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "star.fill")
                .font(.system(size: 60))
                .foregroundStyle(.yellow)

            Text("All Matched!")
                .font(.title.bold())

            Text("\(Int(viewModel.progress.masteryPercentage))% of the alphabet mastered")
                .foregroundStyle(.secondary)

            Button("New Round") {
                viewModel.startSession()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .tint(.green)
        }
    }
}
