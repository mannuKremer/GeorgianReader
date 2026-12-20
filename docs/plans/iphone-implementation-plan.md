# iPhone Implementation Plan

> Implementation guide for today's iPhone-focused work session (2026-07-12).
> Scope: iPhone app only. Explicitly out of scope: CloudKit, FSRS, Watch/Mac redesign.
> Based on codebase review — file references reflect the current code, not the product bible's original milestone plan.

---

## Context: current iPhone state

- Three tabs (`IOSRootView.swift`): Practice (Flashcard / Quiz / Match), Alphabet browser, Progress stats.
- All session logic lives in GeorgianCore ViewModels (`FlashcardViewModel`, `QuizViewModel`, `MatchViewModel`, `AlphabetViewModel`), consumed via SwiftUI `@Environment`.
- **No audio anywhere on iPhone** (Watch and Mac each have their own ad-hoc `AVSpeechSynthesizer`).
- Deployment target is iOS 26.5 — all modern APIs available (interactive widgets, Icon Composer, `@Observable`).

### Pre-existing bugs folded into this plan

1. **Match leaks the answer** — `MatchViewModel.flashWrongPair` and `MatchView.cardState` key the wrong-pair flash by `letterID`, but both columns contain items with those letterIDs. Picking left `ბ` + right `"a"` flashes **four** cards, including the correct `ა` and `"b"` cards. Fixed by Task C.
2. **"Reset Progress" doesn't reset** — `ProgressStatsView.swift:26` calls `viewModel.startSession()` instead of `tracker.resetProgress()`. One-line fix, bundled into Task A.

---

## Task A — Shared Audio Service (do first)

**Why first:** Tasks B and C hook into it; building quiz audio before the service exists means throwaway code.

### Behavior

- One `SpeechService` (`@MainActor @Observable`, retained singleton or environment object) wrapping a single `AVSpeechSynthesizer`. API: `speak(letter:)`, `speak(word:)`, `stop()`.
- Georgian voice: `AVSpeechSynthesisVoice(language: "ka-GE")`, falling back to `en-US` romanization if unavailable (same pattern as the Watch app's `ContentView.speak`).
- Speaks the **Georgian character/word**, never the romanization. (The Mac currently speaks the romanization in en-US — do not copy that.)
- Interrupts any in-flight utterance before speaking (`stopSpeaking(at: .immediate)`).
- Audio session: `.ambient` category so the silent switch mutes it (per bible: "iPhone respects silent mode") — **pending confirmation, see Decisions**.

### Audio rules (bible: "audio confirms, never instructs")

| Surface | Auto-play | Replay button |
|---|---|---|
| Flashcard | On reveal | Yes, after reveal |
| Quiz | On **correct** answer only | No (keeps pace) |
| Match | On successful pair match | No |
| Alphabet detail sheet | On sheet open | Yes |
| Alphabet grid | Never | No |
| Widget | Never (widgets can't play audio) | — |

Never on question presentation. Never on wrong answers — silence + red is the signal.

### Files

- New: `GeorgianCore/Sources/GeorgianCore/Services/SpeechService.swift`
- Edit: `GeorgianReader/Views/FlashcardView.swift`, `GeorgianReader/Views/AlphabetBrowserView.swift` (detail sheet)
- Edit: `GeorgianReader/Views/ProgressStatsView.swift` (bundle the Reset Progress fix: call `tracker.resetProgress()`)
- Later consumed by Quiz/Match (Tasks B, C)

### Dependencies

- GeorgianCore gains an `AVFoundation` import (available on all three platforms).
- Trigger placement: **views trigger audio** (via `.onChange`/`.onAppear`), not ViewModels — simpler for today.

### Complexity: Medium

### Acceptance criteria

- Reveal a flashcard → Georgian pronunciation plays once, automatically.
- Replay button plays again; rapid reveals don't overlap audio.
- Silent switch on → no audio.
- No `AVSpeechSynthesizer` instantiated in any iPhone view.

### Decisions to confirm before coding

1. Silent-mode behavior: `.ambient` (muted by silent switch) — recommended. Confirm.
2. Verify the `ka-GE` voice is actually installed on device/simulator early — if missing, everything falls back to English letter names, which changes how good this feels.

---

## Task B — Quiz Feedback + Retry

### Behavior

- **Correct:** chosen button turns strongly green (filled `borderedProminent`, not tinted `bordered`), success haptic (`UINotificationFeedbackGenerator .success`), pronunciation auto-plays (Task A), advance after ~1s delay.
- **Wrong:** chosen button turns strongly red + error haptic, then after ~400ms becomes **disabled/dimmed**. Question stays. No advance, **no reveal of the correct option**. User keeps picking among remaining options until correct.
- **Scoring:** only a **first-attempt correct** counts toward `correctCount` and `markMastered`. A retried question calls `markUnknown` (seen but not known). Keeps the mastery stat honest.

### Files

- `GeorgianCore/Sources/GeorgianCore/ViewModels/QuizViewModel.swift` — replace `QuizAnswerState` with a retry-aware state machine, e.g. `.unanswered / .wrongAttempts(Set<String>) / .correct(chosen: String)`
- `GeorgianCore/Sources/GeorgianCore/Models/QuizSession.swift` — per-question attempt tracking if needed
- `GeorgianReader/Views/QuizView.swift` — button states, haptics, audio hook

### Dependencies

Task A for success audio (can land first and add the hook after).

### Complexity: Medium

### Acceptance criteria

- Wrong tap → that option flashes red and stays disabled; other options remain tappable; question does not change; correct option is never highlighted.
- Eventually tapping the right option → clear green, haptic, audio, advances after ~1s.
- End screen: `correctCount` counts only first-try successes; a second-try letter shows as seen (not mastered) in the Alphabet tab.

### Decisions to confirm

1. First-try-only scoring — agree? (Alternative of granting mastery on eventual success inflates the mastery gauge; recommend against.)
2. With 4 options, the last remaining option is correct by elimination. Acceptable for v1; note "re-queue failed letters at end of session" as a follow-up, not for today.

---

## Task C — Match Wrong-Pair Behavior

### Behavior

- Wrong pair → **only the two tapped cards** flash red for ~600ms, then selection clears. Nothing else changes state. Correct pair is never revealed, highlighted, or hinted.
- **Fix the identity bug:** key flash state by `MatchItem.id` (UUID), not `letterID` — e.g. `flashingWrongItemIDs: Set<UUID>` in `MatchSession`.
- Recommended extras: error haptic on wrong; light haptic + audio (Task A) on correct match.

### Files

- `GeorgianCore/Sources/GeorgianCore/Models/MatchSession.swift` — `flashingWrongPairIDs: Set<String>` → `Set<UUID>` (rename accordingly)
- `GeorgianCore/Sources/GeorgianCore/ViewModels/MatchViewModel.swift`
- `GeorgianReader/Views/MatchView.swift` — `cardState` simplifies (no `isLeft` special-casing for flash)

### Complexity: Small

### Acceptance criteria

- Tap left `ბ` + right `a` → exactly those two cards flash red; the `ა` and `b` cards visibly do nothing.
- After the flash, all unmatched cards are tappable again; matched cards stay green.
- Completing all pairs still shows the completion view.

### Decisions: none blocking.

---

## Task D — iPhone Widget (passive exposure)

### Behavior

- New iOS widget extension target (e.g. `GeorgianWidget`) linking **GeorgianCore** — content from `LetterStore.shared.frequencyOrdered`. Do **not** hardcode a third copy of the content (the Watch complication's duplication is known debt; don't repeat it).
- Timeline: same slot math as `GeorgianComplication.swift` — 2-hour rotation through frequency-ordered letters, 12 entries / 24h, `.atEnd` policy.
- **Families for v1:**
  - `systemSmall`: big Georgian letter + small dimmed romanization beneath. Purely passive.
  - `systemMedium`: letter large on the left; romanization, letter name, and example word (`ბ / b / Bani / ბავშვი`) on the right.
  - Lock-screen accessory families: **deferred** (Watch complication code ports directly later).
- **Hint hidden/visible state: skipped for v1** (recommended). Interactive toggle needs App Group + AppIntent plumbing and doubles the task. The small widget's dimmed romanization is the compromise.
- **Tap → deep link:** `widgetURL(georgiareader://letter?id=ბ)`. iPhone app handles it via `onOpenURL`: switch to Alphabet tab, present that letter's detail sheet (requires lifting tab selection into state and driving `AlphabetViewModel.selectLetter` from the URL handler). Register the `georgiareader` URL scheme in the iPhone target's Info settings.

### Files / targets

- New widget extension target + `GeorgianWidget.swift` (timeline + views, ~80 lines, crib from `GeorgianComplication.swift`)
- `project.pbxproj` — new target, GeorgianCore link (**do this step in Xcode GUI, not raw pbxproj edits**)
- `GeorgianReader/GeorgianReaderApp.swift`, `GeorgianReader/IOSRootView.swift`, `GeorgianReader/Views/AlphabetBrowserView.swift` — deep-link handling
- iPhone target Info — URL scheme

### Complexity: Large (mostly target/project plumbing, not logic)

### Acceptance criteria

- Small + medium widgets addable from the gallery; show the current frequency-slot letter; letter rolls over with the 2-hour slot.
- Tapping the widget opens the app on the Alphabet tab with that letter's detail sheet showing (and, via Task A, pronunciation plays).
- Coherence check: widget shows the same letter as the Mac menu bar at the same moment (same slot function).

### Decisions to confirm

1. Skip the interactive hide/reveal for v1 — recommended. If wanted anyway, budget +Medium for App Group + AppIntent.
2. Rotation ignores learning progress (cycles all letters, like the complication). Filtering to seen letters needs App-Group-shared progress — defer. Recommended: yes, defer.

### Bible conflict

Milestone 1 explicitly lists widgets as out of scope. This is a deliberate override — amend the bible's Milestone 1 exclusion list when this ships.

---

## Task E — App Icon

### Recommended direction

A single large **ბ** (Bani — Batumi's letter, one of the most distinctive glyphs) in a light weight, white/near-white, centered on a solid deep background (Georgian-flag wine red, or Black Sea deep teal). No gradient-glyph effects, no book/flag clichés.

On iOS 26: build as a layered **Icon Composer** (`.icon`) file for proper Liquid Glass treatment in light/dark/tinted modes. Fallback: classic single 1024×1024 PNG in the existing `AppIcon` set.

### Required assets / changes

- One 1024×1024 master (or Icon Composer document with background + glyph layers)
- Drop into `GeorgianReader/Assets.xcassets` → `AppIcon`. No pbxproj changes.
- Mac/Watch reuse: out of scope today.

### Complexity: Small (once artwork exists — **artwork not yet generated; user must explicitly request it**)

### Acceptance criteria

- Icon visible on home screen and App Library; legible at small sizes; dark/tinted variants hold up.

### Decisions to confirm

1. Glyph: ბ (recommended) vs. ა vs. full word ბათუმი (too much detail at icon size — recommend against).
2. Background color.
3. Explicit go-ahead to generate the artwork.

---

## Architecture / product-bible conflicts identified

- **Widget vs. Milestone 1 exclusion** — deliberate override; update the bible when the widget ships.
- **Quiz currently reveals the correct answer on a wrong tap** — contradicts the new spec and the bible's testing-effect stance; Task B fixes it.
- **Mac speaks romanization in en-US** — Task A establishes the correct pattern (Georgian text, `ka-GE`); Mac adoption is a follow-up, out of today's scope.
- **Audio auto-play:** no conflict — the bible mandates it ("audio is never gated behind a tap"); Task A implements it.
- **Content triplication** (Core / Watch app / complication) remains; the widget deliberately does not add a fourth copy.

---

## Implementation order for today

1. **Task A — SpeechService** (unblocks B, C, and the widget deep-link payoff; includes Reset Progress fix)
2. **Task B — Quiz retry** (biggest pedagogical win)
3. **Task C — Match fix** (small; fixes an answer-leaking bug)
4. **Task D — Widget** (largest; start only with A–C verified)
5. **Task E — Icon** (any time once direction is approved and artwork is requested)

## Stopping point

A + B + C implemented, built, and manually verified on simulator/device = a coherent, shippable improvement. Task D is the stretch goal — if the widget isn't fully working by end of day, park it after target creation + timeline rendering, leaving deep-linking for tomorrow. Do not stop mid-refactor of the Quiz state machine.

## Delegation guide (after plan approval)

| Task | Delegable to a less capable model? |
|---|---|
| C — Match fix | Yes — fully specified, small surface |
| B — Quiz retry | Yes — use acceptance criteria as the test script |
| A — SpeechService | Yes, once the silent-mode decision is settled |
| D — Widget Swift code | Yes (timeline/views); **target creation in Xcode: no** — do in the GUI or with a capable model |
| E — Icon | Artwork: no (needs taste + sign-off); asset-catalog drop afterward: yes |

## Open decisions blocking the start of coding

1. Silent-mode behavior for audio (Task A) — recommend `.ambient` / muted by silent switch.
2. First-try-only quiz scoring (Task B) — recommended.
3. Skip interactive widget hint toggle for v1 (Task D) — recommended.
4. Icon glyph + background color (Task E).
