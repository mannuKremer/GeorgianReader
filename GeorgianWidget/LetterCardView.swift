import SwiftUI
import GeorgianCore

/// Minimalist learning card: a "GEORGIAN" section label, a large wine-red glyph
/// with the letter name beneath it, and labeled SOUND / EXAMPLE fields on the
/// right. Shared by the systemMedium widget and the Live Activity banner.
struct LetterCardView: View {
    let letter: GeorgianLetter

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            sectionLabel("GEORGIAN")

            HStack(alignment: .top, spacing: 20) {
                // Left: large glyph + name
                VStack(alignment: .leading, spacing: 2) {
                    Text(letter.id)
                        .font(.system(size: 84, weight: .medium))
                        .foregroundStyle(Color("GeorgianWine"))
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                    Text(letter.name)
                        .font(.system(size: 13, weight: .semibold))
                        .lineLimit(1)
                }

                // Right: labeled fields
                VStack(alignment: .leading, spacing: 12) {
                    labeledField("SOUND") {
                        Text(letter.romanization)
                            .font(.system(size: 24, weight: .bold))
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                    }
                    labeledField("EXAMPLE") {
                        VStack(alignment: .leading, spacing: 1) {
                            Text(letter.exampleWord)
                                .font(.system(size: 14, weight: .regular))
                                .lineLimit(1)
                                .minimumScaleFactor(0.6)
                            Text(letter.exampleTransliteration)
                                .font(.system(size: 11))
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                                .minimumScaleFactor(0.6)
                        }
                    }
                }

                Spacer(minLength: 0)
            }
        }
        .padding()
    }

    private func sectionLabel(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 11, weight: .semibold))
            .tracking(1.5)
            .foregroundStyle(.tertiary)
    }

    private func labeledField<Value: View>(
        _ label: String,
        @ViewBuilder value: () -> Value
    ) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.system(size: 10, weight: .semibold))
                .tracking(1.2)
                .foregroundStyle(.tertiary)
            value()
        }
    }
}
