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
        let sequence = LetterStore.shared.frequencyOrdered
        let slot = Int(date.timeIntervalSince1970 / Self.intervalSeconds)
        return sequence[slot % sequence.count]
    }
}

struct GeorgianWidgetEntryView: View {
    @Environment(\.widgetFamily) private var family
    var entry: LetterEntry

    var body: some View {
        switch family {
        case .systemMedium:
            mediumView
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

    // MARK: Home screen

    // Small: the letter dominates; the romanization is a quiet hint below.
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

    // Medium: letter on the left, full context on the right.
    private var mediumView: some View {
        HStack(spacing: 20) {
            Text(entry.letter.id)
                .font(.system(size: 80, weight: .light))
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity)

            VStack(alignment: .leading, spacing: 6) {
                Text(entry.letter.name)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                Text(entry.letter.romanization)
                    .font(.system(size: 40, weight: .bold))
                    .foregroundStyle(.secondary)
                    .minimumScaleFactor(0.6)
                Text(entry.letter.exampleWord)
                    .font(.body)
                Text(entry.letter.exampleTransliteration)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 4)
    }

    // MARK: Lock screen

    // Circular: large letter only — tap area is small, keep it legible.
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
