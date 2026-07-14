import SwiftUI
import GeorgianCore

struct QuizView: View {
    @Environment(QuizViewModel.self) private var viewModel

    var body: some View {
        Group {
            if viewModel.session.isComplete {
                QuizCompleteView(viewModel: viewModel)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let question = viewModel.session.currentQuestion {
                VStack(spacing: 22) {
                    questionContent(question)
                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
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
        QuizProgressBar(
            current: viewModel.session.currentIndex,
            total: viewModel.session.totalCount
        )

        Text(question.letter.id)
            .font(.system(size: 130, weight: .regular))
            .foregroundStyle(.tint)
            .minimumScaleFactor(0.5)
            .frame(maxWidth: .infinity)
            .frame(height: 240)
            .practiceCard(cornerRadius: 28)

        Text("WHICH SOUND?")
            .font(.system(size: 12, weight: .semibold))
            .tracking(2)
            .foregroundStyle(.tertiary)
            .padding(.top, 2)

        let columns = [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)]
        LazyVGrid(columns: columns, spacing: 14) {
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

private struct QuizProgressBar: View {
    let current: Int
    let total: Int

    private var fraction: CGFloat {
        total == 0 ? 0 : CGFloat(current + 1) / CGFloat(total)
    }

    var body: some View {
        HStack(spacing: 12) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.primary.opacity(0.08))
                    Capsule().fill(Color.accentColor)
                        .frame(width: max(8, geo.size.width * fraction))
                }
            }
            .frame(height: 8)

            Text("\(current + 1) / \(total)")
                .font(.system(size: 14, weight: .medium))
                .monospacedDigit()
                .foregroundStyle(.secondary)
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
        Button(action: action) {
            Text(romanization)
                .font(.system(size: 24, weight: .semibold))
                .foregroundStyle(foreground)
                .frame(maxWidth: .infinity)
                .frame(height: 74)
                .background(background, in: RoundedRectangle(cornerRadius: 20))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(Color.primary.opacity(state == .idle ? 0.06 : 0), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
        .shadow(color: .black.opacity(state == .idle ? 0.06 : 0), radius: 8, y: 3)
        .opacity(state == .dimmed ? 0.45 : 1)
        .disabled(state != .idle)
        .animation(.easeInOut(duration: 0.2), value: state)
    }

    private var background: Color {
        switch state {
        case .idle, .dimmed: return Color(.secondarySystemGroupedBackground)
        case .correct:       return .green
        case .wrong:         return .red
        }
    }

    private var foreground: Color {
        switch state {
        case .correct, .wrong: return .white
        case .idle, .dimmed:   return .primary
        }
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
        }
    }
}
