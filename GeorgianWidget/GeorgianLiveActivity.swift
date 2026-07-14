import ActivityKit
import WidgetKit
import SwiftUI
import GeorgianCore

/// Live Activity that shows the current Georgian letter as a large card at the
/// bottom of the Lock Screen and in the Dynamic Island. Pure passive exposure —
/// the letter and its sound, no streak or engagement mechanics. Started and
/// updated by the app (see LiveActivityController); content refreshes when the
/// app is opened.
struct GeorgianLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: GeorgianActivityAttributes.self) { context in
            // Lock Screen / banner presentation — reuses the widget's card.
            // Give it a fixed height (the Live Activity offers none), so the
            // card's GeometryReader gets real dimensions and renders exactly
            // like the systemMedium widget instead of collapsing.
            LetterCardView(letter: context.state.letter)
                .frame(height: 150)
                .activityBackgroundTint(nil)
        } dynamicIsland: { context in
            let letter = context.state.letter
            return DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text(letter.id)
                        .font(.system(size: 44, weight: .thin))
                        .minimumScaleFactor(0.5)
                        .padding(.leading, 4)
                }
                DynamicIslandExpandedRegion(.trailing) {
                    VStack(alignment: .trailing, spacing: 2) {
                        Text(letter.romanization)
                            .font(.title.bold())
                        Text(letter.name)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.trailing, 4)
                }
            } compactLeading: {
                Text(letter.id)
                    .font(.system(size: 18, weight: .semibold))
            } compactTrailing: {
                Text(letter.romanization)
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            } minimal: {
                Text(letter.id)
                    .font(.system(size: 16, weight: .semibold))
            }
            .widgetURL(URL(string: "georgiareader://letter?id=\(letter.id.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"))
        }
    }
}
