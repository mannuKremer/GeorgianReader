//
//  GeorgianWidget.swift
//  GeorgianWidget
//
//  Created by Mannu Kremer on 12/07/2026.
//

import WidgetKit
import SwiftUI
import GeorgianCore

struct LetterEntry: TimelineEntry {
    let date: Date
    let letter: GeorgianLetter
}

struct Provider: TimelineProvider {
    // Same slot math as the Mac menu bar ticker and the Watch complication:
    // 2-hour slots on the epoch clock, cycling the frequency-ordered alphabet,
    // so every ambient surface shows the same letter at the same moment.
    private static let intervalSeconds: TimeInterval = 2 * 3600

    func placeholder(in context: Context) -> LetterEntry {
        LetterEntry(date: Date(), letter: letterForDate(Date()))
    }

    func getSnapshot(in context: Context, completion: @escaping (LetterEntry) -> Void) {
        completion(LetterEntry(date: Date(), letter: letterForDate(Date())))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LetterEntry>) -> Void) {
        let interval = Self.intervalSeconds
        let now = Date()
        let currentSlotStart = Date(timeIntervalSince1970: floor(now.timeIntervalSince1970 / interval) * interval)

        // 24 hours of entries (12 slots × 2 hours)
        let entries: [LetterEntry] = (0..<12).map { i in
            let entryDate = currentSlotStart.addingTimeInterval(TimeInterval(i) * interval)
            return LetterEntry(date: entryDate, letter: letterForDate(entryDate))
        }

        completion(Timeline(entries: entries, policy: .atEnd))
    }

    private func letterForDate(_ date: Date) -> GeorgianLetter {
        LetterStore.shared.currentSlotLetter(at: date, interval: Self.intervalSeconds)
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
            LetterCardView(letter: entry.letter)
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
                .containerBackground(Color(.systemBackground), for: .widget)
                .widgetURL(deepLinkURL(for: entry.letter))
        }
        .configurationDisplayName("Georgian Letter")
        .description("A Georgian letter with its sound, changing every 2 hours.")
        // systemSmall/systemMedium are Lock Screen-available by default on
        // iOS 26 (no opt-in modifier exists; availability is only ever removed
        // via disfavoredLocations, which we don't use). So the same card the
        // user places on the Home Screen can also be added below the clock.
        .supportedFamilies([
            .systemSmall, .systemMedium,
            .accessoryCircular, .accessoryRectangular, .accessoryInline
        ])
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
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0])
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15])
}

#Preview(as: .systemMedium) {
    GeorgianWidget()
} timeline: {
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0])
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15])
}

#Preview(as: .accessoryCircular) {
    GeorgianWidget()
} timeline: {
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0])
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15])
}

#Preview(as: .accessoryRectangular) {
    GeorgianWidget()
} timeline: {
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[0])
    LetterEntry(date: .now, letter: LetterStore.shared.frequencyOrdered[15])
}
