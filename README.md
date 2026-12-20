# Georgian Reader

Learn to read the Georgian alphabet by seeing it all day: on your iPhone, your Apple Watch and your Mac menu bar.

I lived in Batumi and could not read a single street sign. Georgian has 33 letters and is read the way it is written, so reading it is a small, bounded problem. This app solves only that. It does not teach the language.

<!-- Images to add: iPhone Practice screen, Watch face, Mac menu bar -->

## What it does

**iPhone**
- Practice in three modes: flashcards, a quiz, and matching letters to sounds.
- An alphabet browser with every letter, its name, its sound and an example word.
- Home Screen and Lock Screen widgets with a new letter every two hours.
- A Live Activity: the current letter as a large card on the Lock Screen and in the Dynamic Island.

**Apple Watch**
- A complication that shows the current letter on the watch face, the same letter as the iPhone and the Mac.
- The Watch app goes through the letters and a few Batumi words; a tap on the complication opens the same letter, with its pronunciation.

**Mac**
- A menu bar app that always shows the current letter, with a small practice card behind it.

Audio always speaks Georgian. If the Georgian voice is not installed, the app stays silent rather than reading a letter with an English accent.

## How it works

```mermaid
flowchart LR
    Core[GeorgianCore<br/>Swift package:<br/>letters, quiz logic, progress, speech]
    Core --> Phone[iPhone app]
    Core --> Widget[Widgets and<br/>Live Activity]
    Core --> Mac[Mac menu bar app]
    Watch[Watch app and<br/>complication<br/>own copy of the content]
```

- **The letter is a function of the clock.** Time is divided into two hour slots, and each slot maps to one letter. The widgets, the Watch complication and the Mac show the same letter without a server and without talking to each other.
- **Letters come in order of frequency,** not in alphabetical order, so the common ones appear first.
- **Progress is local.** Each app keeps its own progress on its device. There is no account and no tracking.

## Design decisions

- Seeing beats studying. A glance at the Lock Screen counts as learning, so the app needs no streaks and no reminders.
- The goal is to stop needing the app.
- No third party dependencies.

## Project structure

| Path | What |
|---|---|
| `GeorgianCore/` | Shared Swift package: letters, view models, progress, speech, with tests |
| `GeorgianReader/` | iPhone app (SwiftUI) |
| `GeorgianWidget/` | Widgets and the Live Activity |
| `GeorgianReaderWatch Watch App/` | Apple Watch app |
| `GeorgianComplication/` | Watch complication |
| `GeorgianReaderMac/` | Mac menu bar app |
| `CLAUDE.md` | The product bible: vision, the learning science behind it, and the decisions per platform |
| `docs/plans/` | The build plans from July |

## Running it

1. Open `GeorgianReader.xcodeproj` in a version of Xcode with the iOS 26.5 SDK.
2. Choose your own team under Signing & Capabilities.
3. Pick a scheme: `GeorgianReader` (iPhone), `GeorgianReaderWatch Watch App` or `GeorgianReaderMac`.

Tests: `cd GeorgianCore && swift test`

## What came next

This was the first version of an idea: learning by exposure instead of by lessons. I later took it to whole vocabularies in [AlwaysOnLingo](https://github.com/mannuKremer/AlwaysOnLingo).

## Built with Claude

I defined the product and made the decisions. Much of the code was written with Claude Code.

## License

MIT, see `LICENSE`.
