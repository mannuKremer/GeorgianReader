import SwiftUI
import GeorgianCore

struct MatchView: View {
    @Environment(MatchViewModel.self) private var viewModel

    var body: some View {
        Group {
            if viewModel.session.isComplete {
                MatchCompleteView(viewModel: viewModel)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                VStack(spacing: 18) {
                    Text("TAP A LETTER, THEN ITS SOUND")
                        .font(.system(size: 12, weight: .semibold))
                        .tracking(1.5)
                        .foregroundStyle(.tertiary)

                    HStack(alignment: .top, spacing: 14) {
                        VStack(spacing: 12) {
                            ForEach(viewModel.session.leftItems) { item in
                                MatchCard(
                                    item: item,
                                    state: cardState(for: item, isLeft: true)
                                ) {
                                    viewModel.selectLeft(item)
                                }
                            }
                        }

                        VStack(spacing: 12) {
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

                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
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
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(state == .matched ? .secondary : .primary)
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .background(backgroundColor, in: RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(borderColor, lineWidth: 2)
                )
        }
        .buttonStyle(.plain)
        .shadow(color: .black.opacity(state == .idle ? 0.05 : 0), radius: 6, y: 2)
        .disabled(state == .matched || state == .flashWrong)
        .animation(.easeInOut(duration: 0.2), value: state)
    }

    private var backgroundColor: Color {
        switch state {
        case .idle:       return Color(.secondarySystemGroupedBackground)
        case .selected:   return Color.accentColor.opacity(0.12)
        case .matched:    return .green.opacity(0.15)
        case .flashWrong: return .red.opacity(0.15)
        }
    }

    private var borderColor: Color {
        switch state {
        case .selected:   return .accentColor
        case .matched:    return .green
        case .flashWrong: return .red
        case .idle:       return .clear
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
        }
    }
}
