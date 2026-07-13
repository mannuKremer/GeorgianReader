//
//  GeorgianWidget.swift
//  GeorgianWidget
//
//  Created by Mannu Kremer on 12/07/2026.
//

import WidgetKit
import SwiftUI
import AppIntents
import GeorgianCore

struct LetterEntry: TimelineEntry {
    let date: Date
    let letter: GeorgianLetter
    let isRevealed: Bool
}

struct Provider: TimelineProvider {
    // Same slot math as the Mac menu bar ticker and the Watch complication:
    // 2-hour slots on the epoch clock, cycling the frequency-ordered alphabet,
    // so every ambient surface shows the same letter at the same moment.
    private static let intervalSeconds: TimeInterval = 2 * 3600

    func placeholder(in context: Context) -> LetterEntry {
        let (letter, revealed) = letterAndReveal(for: Date())
        return LetterEntry(date: Date(), letter: letter, isRevealed: revealed)
    }

    func getSnapshot(in context: Context, completion: @escaping (LetterEntry) -> Void) {
        let (letter, revealed) = letterAndReveal(for: Date())
        completion(LetterEntry(date: Date(), letter: letter, isRevealed: revealed))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LetterEntry>) -> Void) {
        let interval = Self.intervalSeconds
        let now = Date()
        let currentSlotStart = Date(timeIntervalSince1970: floor(now.timeIntervalSince1970 / interval) * interval)

        // 24 hours of entries (12 slots × 2 hours)
        let entries: [LetterEntry] = (0..<12).map { i in
            let entryDate = currentSlotStart.addingTimeInterval(TimeInterval(i) * interval)
            let (letter, revealed) = letterAndReveal(for: entryDate)
            return LetterEntry(date: entryDate, letter: letter, isRevealed: revealed)
        }

        completion(Timeline(entries: entries, policy: .atEnd))
    }

    // Combines the natural time slot with the user's manual "Next" taps, and
    // marks the entry revealed only if the user tapped Reveal on this exact
    // letter — so a new letter (via time or Next) always starts hidden again.
    private func letterAndReveal(for date: Date) -> (GeorgianLetter, Bool) {
        let sequence = LetterStore.shared.frequencyOrdered
        let slot = Int(date.timeIntervalSince1970 / Self.intervalSeconds)
        let index = (slot + WidgetInteractionState.manualOffset) % sequence.count
        let letter = sequence[(index + sequence.count) % sequence.count]
        let revealed = WidgetInteractionState.revealedLetterID == letter.id
        return (letter, revealed)
    }
}

struct GeorgianWidgetEntryView: View {
    @Environment(\.widgetFamily) private var family
    var entry: LetterEntry

    var body: some View {
        switch family {
        case .systemSmall:
            smallView
        case .systemMedium:
            // On the home screen this is the dense info card.
            // On the iOS 26 lock screen (elevated mounting) this same view
            // renders inside the Liquid Glass card — letter-dominant layout
            // works well in both contexts.
            lockScreenCardView
        case .accessoryCircular:
            circularView
        case .accessoryRectangular:
            rectangularView
        case .accessoryInline:
            Text("\(entry.letter.id) · \(entry.letter.romanization)")
        default:
            smallView
        }
    }

    // MARK: Home screen — small

    // Small: letter dominates, romanization is a quiet hint below.
    private var smallView: some View {
        VStack(spacing: 4) {
            Text(entry.letter.id)
                .font(.system(size: 72, weight: .light))
                .minimumScaleFactor(0.6)
            Text(entry.letter.romanization)
                .font(.headline)
                .foregroundStyle(.tertiary)
        }
    }

    // MARK: Interactive lock screen card — medium (also works on home screen)

    // The big glyph is the focal point. The sound stays hidden until the user
    // taps Reveal (active recall), then Next moves on. This is the YAZIO-style
    // raised card on the iOS 26 lock screen when mounting style is .elevated.
    private var lockScreenCardView: some View {
        HStack(alignment: .center, spacing: 12) {
            // Left: massive Georgian glyph
            Text(entry.letter.id)
                .font(.system(size: 96, weight: .thin))
                .minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity)

            // Right: hidden prompt or revealed answer, plus action buttons
            VStack(alignment: .leading, spacing: 6) {
                if entry.isRevealed {
                    Text(entry.letter.romanization)
                        .font(.system(size: 44, weight: .semibold))
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                    Text(entry.letter.name)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                } else {
                    Text("What sound?")
                        .font(.title3.weight(.medium))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }

                HStack(spacing: 8) {
                    if !entry.isRevealed {
                        Button(intent: RevealLetterIntent(letterID: entry.letter.id)) {
                            Label("Reveal", systemImage: "eye.fill")
                                .font(.caption.bold())
                        }
                        .tint(.accentColor)
                    }

                    Button(intent: NextLetterIntent()) {
                        Label("Next", systemImage: "chevron.right")
                            .font(.caption.bold())
                            .labelStyle(.titleAndIcon)
                    }
                    .tint(.secondary)
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.capsule)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: Lock screen accessory widgets

    // Circular: single letter — legible at the smallest slot.
    private var circularView: some View {
        ZStack {
            AccessoryWidgetBackground()
            Text(entry.letter.id)
                .font(.system(size: 36, weight: .bold))
                .minimumScaleFactor(0.6)
        }
    }

    // Rectangular: letter big on the left, name + romanization on the right.
    private var rectangularView: some View {
        GeometryReader { geo in
            let large = geo.size.height > 62
            HStack(alignment: .center, spacing: 12) {
                Text(entry.letter.id)
                    .font(.system(size: large ? 62 : 44, weight: .bold))
                    .lineLimit(1)

                VStack(alignment: .leading, spacing: 0) {
                    Text(entry.letter.name)
                        .font(.system(size: large ? 14 : 11, weight: .medium))
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                    Spacer(minLength: large ? 6 : 2)
                    Text(entry.letter.romanization)
                        .font(.system(size: large ? 52 : 36, weight: .bold))
                        .foregroundStyle(.secondary)
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .leading)
        }
    }
}

struct GeorgianWidget: Widget {
    let kind: String = "GeorgianWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            GeorgianWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
                .widgetURL(deepLinkURL(for: entry.letter))
        }
        .configurationDisplayName("Georgian Letter")
        .description("A Georgian letter with its sound, changing every 2 hours.")
        .supportedFamilies([
            .systemSmall, .systemMedium,
            .accessoryCircular, .accessoryRectangular, .accessoryInline
        ])
        // .elevated: the Liquid Glass raised-card look on the iOS 26 lock screen.
        // .recessed: the inset style (e.g. StandBy).
        // Declaring both lets the system place the widget wherever the user wants.
        .supportedMountingStyles([.elevated, .recessed])
    }

    private func deepLinkURL(for letter: GeorgianLetter) -> URL? {
        let encoded = letter.id.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        return URL(string: "georgiareader://letter?id=\(encoded)")
    }
}

// MARK: Previews

#Preview(as: .systemSmall) {
    GeorgianWidget()
} timeline: {
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0], isRevealed: false)
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15], isRevealed: false)
}

#Preview(as: .systemMedium) {
    GeorgianWidget()
} timeline: {
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0], isRevealed: false)
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0], isRevealed: true)
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15], isRevealed: false)
}

#Preview(as: .accessoryCircular) {
    GeorgianWidget()
} timeline: {
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0], isRevealed: false)
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15], isRevealed: false)
}

#Preview(as: .accessoryRectangular) {
    GeorgianWidget()
} timeline: {
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0], isRevealed: false)
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15], isRevealed: false)
}
