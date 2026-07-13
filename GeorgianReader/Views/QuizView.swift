import SwiftUI
import GeorgianCore

struct QuizView: View {
    @Environment(QuizViewModel.self) private var viewModel

    var body: some View {
        VStack(spacing: 32) {
            if viewModel.session.isComplete {
                QuizCompleteView(viewModel: viewModel)
            } else if let question = viewModel.session.currentQuestion {
                questionContent(question)
            }
        }
        .padding()
        .sensoryFeedback(trigger: viewModel.answerState) { _, newState in
            switch newState {
            case .correct:
                return .success
            case .answering(let wrongAttempts) where !wrongAttempts.isEmpty:
                return .error
            default:
                return nil
            }
        }
        .onChange(of: viewModel.answerState) { _, newState in
            if case .correct = newState, let question = viewModel.session.currentQuestion {
                SpeechService.shared.speak(letter: question.letter)
            }
        }
    }

    @ViewBuilder
    private func questionContent(_ question: QuizQuestion) -> some View {
        Text("\(viewModel.session.currentIndex + 1) / \(viewModel.session.totalCount)")
            .font(.caption)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .trailing)

        Text(question.letter.id)
            .font(.system(size: 120, weight: .light))
            .frame(maxWidth: .infinity)
            .frame(height: 200)
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 20))

        let columns = [GridItem(.flexible()), GridItem(.flexible())]
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(question.options, id: \.self) { option in
                OptionButton(
                    romanization: option,
                    state: buttonState(for: option, question: question)
                ) {
                    viewModel.selectOption(option)
                }
            }
        }
    }

    private func buttonState(for romanization: String, question: QuizQuestion) -> OptionButtonState {
        switch viewModel.answerState {
        case .answering(let wrongAttempts):
            return wrongAttempts.contains(romanization) ? .wrong : .idle
        case .correct:
            return romanization == question.correctRomanization ? .correct : .dimmed
        }
    }
}

private enum OptionButtonState {
    case idle, correct, wrong, dimmed
}

private struct OptionButton: View {
    let romanization: String
    let state: OptionButtonState
    let action: () -> Void

    var body: some View {
        Group {
            // Correct and wrong get filled, saturated buttons so the
            // feedback is unmissable; idle stays a quiet bordered button.
            switch state {
            case .correct:
                Button(action: action) { label }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
            case .wrong:
                Button(action: action) { label }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
            case .idle, .dimmed:
                Button(action: action) { label }
                    .buttonStyle(.bordered)
                    .tint(.primary)
            }
        }
        .opacity(state == .dimmed ? 0.4 : 1.0)
        .disabled(state != .idle)
        .animation(.easeInOut(duration: 0.2), value: state)
    }

    private var label: some View {
        Text(romanization)
            .font(.title2.bold())
            .frame(maxWidth: .infinity)
            .frame(height: 60)
    }
}

private struct QuizCompleteView: View {
    let viewModel: QuizViewModel

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.green)

            Text("Quiz Complete!")
                .font(.title.bold())

            Text("\(viewModel.session.correctCount) / \(viewModel.session.totalCount) correct")
                .font(.title3)
                .foregroundStyle(.secondary)

            Text("\(Int(viewModel.progress.masteryPercentage))% of the alphabet mastered")
                .foregroundStyle(.secondary)

            Button("New Quiz") {
                viewModel.startSession()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .tint(.green)
        }
    }
}
