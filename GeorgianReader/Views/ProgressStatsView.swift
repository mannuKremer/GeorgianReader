import SwiftUI
import GeorgianCore

struct ProgressStatsView: View {
    @Environment(FlashcardViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List {
                Section("Mastery") {
                    MasteryGauge(percentage: viewModel.progress.masteryPercentage)
                        .padding(.vertical, 8)

                    LabeledContent("Mastered", value: "\(viewModel.progress.masteredLetterIDs.count) / 33")
                    LabeledContent("Seen", value: "\(viewModel.progress.seenLetterIDs.count) / 33")
                }

                Section("Sessions") {
                    LabeledContent("Total sessions", value: "\(viewModel.progress.totalSessionCount)")
                    if let date = viewModel.progress.lastStudiedDate {
                        LabeledContent("Last studied", value: date.formatted(.relative(presentation: .named)))
                    }
                }

                Section {
                    Button("Reset Progress", role: .destructive) {
                        viewModel.resetProgress()
                    }
                }
            }
            .navigationTitle("Progress")
        }
    }
}

private struct MasteryGauge: View {
    let percentage: Double

    var body: some View {
        Gauge(value: percentage, in: 0...100) {
            Text("Mastery")
        } currentValueLabel: {
            Text("\(Int(percentage))%")
        }
        .gaugeStyle(.accessoryCircular)
        .scaleEffect(1.5)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}
