import WidgetKit
import SwiftUI

private struct ComplicationItem {
    let georgian: String
    let romanization: String
    let isWord: Bool
    let subtitle: String
}

// All 33 letters in frequency order, then 5 Batumi words = 38 items total.
// One full cycle = 76 hours (~3 days) at 2-hour intervals.
private let startingSet: [ComplicationItem] = [
    ComplicationItem(georgian: "ა", romanization: "a",   isWord: false, subtitle: "Ani"),
    ComplicationItem(georgian: "ე", romanization: "e",   isWord: false, subtitle: "Eni"),
    ComplicationItem(georgian: "ი", romanization: "i",   isWord: false, subtitle: "Ini"),
    ComplicationItem(georgian: "ო", romanization: "o",   isWord: false, subtitle: "Oni"),
    ComplicationItem(georgian: "ნ", romanization: "n",   isWord: false, subtitle: "Nari"),
    ComplicationItem(georgian: "რ", romanization: "r",   isWord: false, subtitle: "Rae"),
    ComplicationItem(georgian: "ს", romanization: "s",   isWord: false, subtitle: "Sani"),
    ComplicationItem(georgian: "თ", romanization: "t",   isWord: false, subtitle: "Tani"),
    ComplicationItem(georgian: "ლ", romanization: "l",   isWord: false, subtitle: "Lasi"),
    ComplicationItem(georgian: "მ", romanization: "m",   isWord: false, subtitle: "Mani"),
    ComplicationItem(georgian: "უ", romanization: "u",   isWord: false, subtitle: "Uni"),
    ComplicationItem(georgian: "კ", romanization: "k'",  isWord: false, subtitle: "K'ani"),
    ComplicationItem(georgian: "გ", romanization: "g",   isWord: false, subtitle: "Gani"),
    ComplicationItem(georgian: "ვ", romanization: "v",   isWord: false, subtitle: "Vini"),
    ComplicationItem(georgian: "დ", romanization: "d",   isWord: false, subtitle: "Doni"),
    ComplicationItem(georgian: "ბ", romanization: "b",   isWord: false, subtitle: "Bani"),
    ComplicationItem(georgian: "შ", romanization: "sh",  isWord: false, subtitle: "Shini"),
    ComplicationItem(georgian: "ხ", romanization: "kh",  isWord: false, subtitle: "Khani"),
    ComplicationItem(georgian: "ფ", romanization: "ph",  isWord: false, subtitle: "Pari"),
    ComplicationItem(georgian: "ც", romanization: "ts",  isWord: false, subtitle: "Tsani"),
    ComplicationItem(georgian: "ჩ", romanization: "ch",  isWord: false, subtitle: "Chini"),
    ComplicationItem(georgian: "წ", romanization: "ts'", isWord: false, subtitle: "Ts'ili"),
    ComplicationItem(georgian: "ტ", romanization: "t'",  isWord: false, subtitle: "T'ari"),
    ComplicationItem(georgian: "ჯ", romanization: "j",   isWord: false, subtitle: "Jani"),
    ComplicationItem(georgian: "ქ", romanization: "k",   isWord: false, subtitle: "Kani"),
    ComplicationItem(georgian: "ყ", romanization: "q'",  isWord: false, subtitle: "Q'ari"),
    ComplicationItem(georgian: "ძ", romanization: "dz",  isWord: false, subtitle: "Dzili"),
    ComplicationItem(georgian: "ჭ", romanization: "ch'", isWord: false, subtitle: "Ch'ari"),
    ComplicationItem(georgian: "ღ", romanization: "gh",  isWord: false, subtitle: "Ghani"),
    ComplicationItem(georgian: "ზ", romanization: "z",   isWord: false, subtitle: "Zeni"),
    ComplicationItem(georgian: "ჰ", romanization: "h",   isWord: false, subtitle: "Hae"),
    ComplicationItem(georgian: "ჟ", romanization: "zh",  isWord: false, subtitle: "Zhani"),
    ComplicationItem(georgian: "პ", romanization: "p'",  isWord: false, subtitle: "P'ari"),
    ComplicationItem(georgian: "ბათუმი",    romanization: "Ba·tu·mi",     isWord: true, subtitle: "Your city"),
    ComplicationItem(georgian: "ბულვარი",   romanization: "Bul·va·ri",    isWord: true, subtitle: "Boulevard"),
    ComplicationItem(georgian: "კაფე",      romanization: "Ka·fe",        isWord: true, subtitle: "Café"),
    ComplicationItem(georgian: "ღვინო",     romanization: "Ghvi·no",      isWord: true, subtitle: "Wine"),
    ComplicationItem(georgian: "გამარჯობა", romanization: "Ga·mar·jo·ba", isWord: true, subtitle: "Hello"),
]

struct GeorgianEntry: TimelineEntry {
    let date: Date
    let georgian: String
    let romanization: String
    let isWord: Bool
    let subtitle: String
}

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> GeorgianEntry {
        GeorgianEntry(date: Date(), georgian: "ბ", romanization: "b", isWord: false, subtitle: "Bani")
    }

    func getSnapshot(in context: Context, completion: @escaping (GeorgianEntry) -> Void) {
        let item = itemForDate(Date())
        completion(GeorgianEntry(date: Date(), georgian: item.georgian, romanization: item.romanization, isWord: item.isWord, subtitle: item.subtitle))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<GeorgianEntry>) -> Void) {
        let intervalSeconds: TimeInterval = 2 * 3600
        let now = Date()
        let currentSlotStart = Date(timeIntervalSince1970: floor(now.timeIntervalSince1970 / intervalSeconds) * intervalSeconds)
        let epochSlot = Int(currentSlotStart.timeIntervalSince1970) / Int(intervalSeconds)

        // 24 hours of entries (12 slots × 2 hours)
        let entries: [GeorgianEntry] = (0..<12).map { i in
            let entryDate = currentSlotStart.addingTimeInterval(TimeInterval(i) * intervalSeconds)
            let item = startingSet[(epochSlot + i) % startingSet.count]
            return GeorgianEntry(date: entryDate, georgian: item.georgian, romanization: item.romanization, isWord: item.isWord, subtitle: item.subtitle)
        }

        completion(Timeline(entries: entries, policy: .atEnd))
    }

    private func itemForDate(_ date: Date) -> ComplicationItem {
        let intervalSeconds: TimeInterval = 2 * 3600
        let epochSlot = Int(date.timeIntervalSince1970 / intervalSeconds)
        return startingSet[epochSlot % startingSet.count]
    }
}

struct GeorgianComplicationEntryView: View {
    @Environment(\.widgetFamily) private var family
    var entry: GeorgianEntry

    var body: some View {
        #if os(watchOS)
        switch family {
        case .accessoryCircular:
            circularView
        case .accessoryRectangular:
            rectangularView
        case .accessoryCorner:
            cornerView
        case .accessoryInline:
            Text("\(entry.georgian) · \(entry.romanization)")
        default:
            circularView
        }
        #else
        circularView
        #endif
    }

    private var circularView: some View {
        ZStack {
            AccessoryWidgetBackground()
            if entry.isWord {
                Text(entry.georgian)
                    .font(.system(size: 16, weight: .bold))
                    .minimumScaleFactor(0.7)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            } else {
                Text(entry.georgian)
                    .font(.system(size: 36, weight: .bold))
                    .minimumScaleFactor(0.6)
            }
        }
    }

    @ViewBuilder private var rectangularView: some View {
        if entry.isWord {
            wordRectangularView
        } else {
            letterRectangularView
        }
    }

    // GeometryReader detects whether we're in the large Modular bottom slot (~80pt tall)
    // or a regular rectangular slot (~50pt tall) and serves different font sizes.
    private var letterRectangularView: some View {
        GeometryReader { geo in
            let large = geo.size.height > 62
            HStack(alignment: .center, spacing: 12) {
                Text(entry.georgian)
                    .font(.system(size: large ? 62 : 44, weight: .bold))
                    .lineLimit(1)

                VStack(alignment: .leading, spacing: 0) {
                    Text(entry.subtitle)
                        .font(.system(size: large ? 14 : 11, weight: .medium))
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                    Spacer(minLength: large ? 6 : 2)
                    Text(entry.romanization)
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

    // Same adaptive approach: large Modular slot gets bigger fonts throughout.
    // Right side shows the first letter of the word as a decorative accent.
    private var wordRectangularView: some View {
        GeometryReader { geo in
            let large = geo.size.height > 62
            HStack(alignment: .center, spacing: 8) {
                VStack(alignment: .leading, spacing: 0) {
                    Text(entry.subtitle)
                        .font(.system(size: large ? 14 : 11, weight: .medium))
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                    Spacer(minLength: large ? 6 : 2)
                    Text(entry.georgian)
                        .font(.system(size: large ? 40 : 30, weight: .bold))
                        .minimumScaleFactor(0.65)
                        .lineLimit(1)
                    Text(entry.romanization)
                        .font(.system(size: large ? 20 : 15, weight: .medium))
                        .foregroundStyle(.secondary)
                        .minimumScaleFactor(0.8)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Text(String(entry.georgian.prefix(1)))
                    .font(.system(size: large ? 62 : 46, weight: .bold))
                    .foregroundStyle(.tertiary)
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .leading)
        }
    }

    private var cornerView: some View {
        #if os(watchOS)
        Text(entry.georgian)
            .font(.system(size: 18, weight: .semibold))
            .widgetLabel(entry.romanization)
        #else
        Text(entry.georgian)
            .font(.system(size: 18, weight: .semibold))
        #endif
    }
}

struct GeorgianComplication: Widget {
    let kind: String = "GeorgianComplication"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            GeorgianComplicationEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
                .widgetURL(URL(string: "georgiareader://open?item=\(entry.georgian.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")")!)
        }
        .configurationDisplayName("Georgian Reader")
        .description("A Georgian letter or word, changing every 2 hours.")
        #if os(watchOS)
        .supportedFamilies([.accessoryCircular, .accessoryRectangular, .accessoryCorner, .accessoryInline])
        #endif
    }
}

#if os(watchOS)
#Preview(as: .accessoryCircular) {
    GeorgianComplication()
} timeline: {
    GeorgianEntry(date: .now, georgian: "ბ", romanization: "b", isWord: false, subtitle: "Bani")
    GeorgianEntry(date: .now, georgian: "ბათუმი", romanization: "Ba·tu·mi", isWord: true, subtitle: "Your city")
}

#Preview(as: .accessoryRectangular) {
    GeorgianComplication()
} timeline: {
    GeorgianEntry(date: .now, georgian: "ბ", romanization: "b", isWord: false, subtitle: "Bani")
    GeorgianEntry(date: .now, georgian: "გამარჯობა", romanization: "Ga·mar·jo·ba", isWord: true, subtitle: "Hello")
}
#endif
