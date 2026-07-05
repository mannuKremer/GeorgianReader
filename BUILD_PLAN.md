# Georgian Reader — Build Plan

## Current State

- Xcode project with 3 targets: iPhone, Apple Watch, macOS Menu Bar
- `GeorgianCore` local Swift package: all 33 letters, models, view models, basic scheduler stub
- `CLAUDE.md` product bible (source of truth for all decisions)
- GitHub: https://github.com/mannuKremer/GeorgianReader (private)

---

## Milestone 1 Goal

Prove the multi-device exposure loop:

> See Georgian on Watch/iPhone/Mac → hear it → encounter it in Batumi → recognize it → feel motivated to continue.

No FSRS. No CloudKit yet. No camera. No advanced scheduling.

---

## Build Order

### Slice 1 — Watch Exposure (today) ✅ in progress
The first visible result. Watch shows Georgian letters and Batumi words one at a time with transliteration and audio.

### Slice 2 — iPhone Exposure
iPhone shows the same content set with audio, simple tap-to-reveal interaction, and basic seen-count tracking (UserDefaults).

### Slice 3 — Mac Menu Bar Passive Display
Menu bar cycles through letters/words on a timer, phonetics fade in after 3 seconds.

### Slice 4 — CloudKit Sync
Sync the seen-count state across devices so Watch and Mac only show letters the iPhone has introduced.

---

## Starting Content Set

10 letters (most frequent) + 5 Batumi words = 15 items for Milestone 1.

**Letters:**
ა (a), ბ (b), გ (g), დ (d), ე (e), ვ (v), ი (i), თ (t), კ (k'), მ (m)

**Batumi words:**
ბათუმი (Batumi), ბულვარი (Boulevard), კაფე (Café), ღვინო (Wine), გამარჯობა (Hello)

---

## Manual Testing — Watch Slice

1. Open Xcode, select scheme **GeorgianReaderWatch Watch App**
2. Choose destination **Apple Watch Series 11**
3. Press ▶ Run
4. Verify: Georgian letter appears immediately on launch
5. Verify: Transliteration and letter name/context are visible
6. Tap Next → next item appears
7. Tap 🔊 → audio plays (works on real Watch; simulator audio may be silent)
8. Scroll through all 15 items

---

## Stop Points — Ask Before Continuing

- **Before Slice 4 (CloudKit):** confirm content set and interaction design are right first
- **Before FSRS:** confirm 2–3 weeks of real usage data exists
- **Before camera:** confirm the exposure loop is genuinely useful in daily life
- **Before any backend:** confirm one of the conditions in CLAUDE.md is met

---

## Not In This Plan

- FSRS or intelligent scheduling
- Custom backend / API / database
- Camera / phonetic overlay
- Widgets, Live Activities, Siri
- Full 33-letter curriculum
