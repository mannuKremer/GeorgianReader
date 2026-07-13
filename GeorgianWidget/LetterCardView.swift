import SwiftUI
import GeorgianCore

/// The letter card: massive glyph on the left; romanization, name, and example
/// on the right. Shared by the systemMedium widget and the Live Activity so both
/// stay visually identical. Extracted verbatim from the widget's medium view —
/// no design change.
struct LetterCardView: View {
    let letter: GeorgianLetter

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            // Left: massive Georgian glyph
            Text(letter.id)
                .font(.system(size: 110, weight: .thin))
                .minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity, alignment: .center)

            // Right: romanization large + name + example small
            VStack(alignment: .leading, spacing: 4) {
                Spacer()

                Text(letter.romanization)
                    .font(.system(size: 52, weight: .semibold))
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)

                Text(letter.name)
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Spacer()

                Text(letter.exampleWord)
                    .font(.subheadline)
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
                Text(letter.exampleTransliteration)
                    .font(.caption2)
                    .foregroundStyle(.quaternary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.trailing, 4)
        }
    }
}
