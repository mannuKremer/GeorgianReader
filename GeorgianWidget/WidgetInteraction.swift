//
//  WidgetInteraction.swift
//  GeorgianWidget
//
//  Interactive state + AppIntents for the lock screen recall card.
//

import AppIntents
import Foundation
import WidgetKit

/// Ephemeral UI state for the interactive widget.
///
/// The button intents below run inside the widget extension's process, and the
/// timeline provider reads this state back from the same process — so the
/// extension's own `UserDefaults` is sufficient. No App Group entitlement is
/// required because the main app never needs to see this state.
enum WidgetInteractionState {
    private static let defaults = UserDefaults.standard
    private static let offsetKey = "GeorgianWidget.manualOffset"
    private static let revealedKey = "GeorgianWidget.revealedLetterID"

    /// How many times the user has tapped "Next", added on top of the natural
    /// 2-hour rotation so manual advances and time advances compose cleanly.
    static var manualOffset: Int {
        defaults.integer(forKey: offsetKey)
    }

    /// The id of the letter whose sound is currently revealed, if any.
    static var revealedLetterID: String? {
        defaults.string(forKey: revealedKey)
    }

    static func reveal(letterID: String) {
        defaults.set(letterID, forKey: revealedKey)
    }

    static func advance() {
        defaults.set(manualOffset + 1, forKey: offsetKey)
        defaults.removeObject(forKey: revealedKey)
    }
}

/// Reveals the romanization for the letter currently on the card.
/// `.alwaysAllowed` lets it run while the phone is locked — essential on the
/// lock screen, where requiring Face ID would break the recall interaction.
struct RevealLetterIntent: AppIntent {
    static var title: LocalizedStringResource = "Reveal Sound"
    static var authenticationPolicy: IntentAuthenticationPolicy { .alwaysAllowed }

    @Parameter(title: "Letter ID")
    var letterID: String

    init() {}
    init(letterID: String) { self.letterID = letterID }

    func perform() async throws -> some IntentResult {
        WidgetInteractionState.reveal(letterID: letterID)
        return .result()
    }
}

/// Advances to the next letter and re-hides the sound.
struct NextLetterIntent: AppIntent {
    static var title: LocalizedStringResource = "Next Letter"
    static var authenticationPolicy: IntentAuthenticationPolicy { .alwaysAllowed }

    init() {}

    func perform() async throws -> some IntentResult {
        WidgetInteractionState.advance()
        return .result()
    }
}
