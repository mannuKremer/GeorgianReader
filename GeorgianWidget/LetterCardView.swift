import SwiftUI
import GeorgianCore

/// Information-dense learning card, sized to its container. The glyph and the
/// sound sit large across the top; the example word runs along the bottom, so
/// content spreads across the whole card instead of leaving dead space.
/// Optimized for passive exposure (everything visible at a glance), not
/// minimalism. Shared by the systemMedium widget and the Live Activity banner.
struct LetterCardView: View {
    let letter: GeorgianLetter

    var body: some View {
        GeometryReader { geo in
            // Glyph scales with the card: bigger card ⇒ bigger letter.
            let glyphSize = min(geo.size.height * 0.60, geo.size.width * 0.34)

            VStack(alignment: .leading, spacing: 10) {
                // Top: glyph + name on the left, the sound large beside it.
                HStack(alignment: .center, spacing: 20) {
                    VStack(spacing: 0) {
                        Text(letter.id)
                            .font(.system(size: glyphSize, weight: .medium))
                            .foregroundStyle(Color("GeorgianWine"))
                            .minimumScaleFactor(0.5)
                            .lineLimit(1)
                        Text(letter.name)
                            .font(.system(size: 15, weight: .semibold))
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                    }
                    .fixedSize(horizontal: true, vertical: false)

                    VStack(alignment: .leading, spacing: 2) {
                        fieldLabel("SOUND")
                        Text(letter.romanization)
                            .font(.system(size: 40, weight: .bold))
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                    }

                    Spacer(minLength: 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)

                // Bottom: example word runs along the full width.
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    fieldLabel("EXAMPLE")
                    Text(letter.exampleWord)
                        .font(.system(size: 18, weight: .medium))
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                    Text(letter.exampleTransliteration)
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                    Spacer(minLength: 0)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .padding()
    }

    private func fieldLabel(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 10, weight: .semibold))
            .tracking(1.2)
            .foregroundStyle(.tertiary)
    }
}
