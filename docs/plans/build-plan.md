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

## Watch Philosophy

The Watch is an **ambient exposure device**, not a study tool.

Primary mechanism: **Watch Face complication** — a Georgian letter or Batumi word visible all day, changing every 2–3 hours. The user glances at their watch 80+ times per day. Each glance is a passive exposure. No interaction required.

Secondary mechanism: **Detail screen** — tapping the complication opens the Watch app to that item, showing Georgian text + romanization + optional audio. This is where the user can hear the pronunciation if they want to.

The current tap-through card experience is a valid detail screen. It is not the primary Watch experience.

---

## Build Order

### Slice 1 — Watch Detail Screen ✅ done
Tap-through cards showing Georgian letters and Batumi words with transliteration and audio. Used as the detail view when the complication is tapped.

### Slice 2 — Watch Face Complication ✅ done
A WidgetKit complication that sits on the watch face all day. Shows one Georgian letter or Batumi word, cycling every 2 hours. Tapping opens the Watch detail screen to that item.

### Slice 3 — iPhone Exposure
iPhone shows the same content set with audio and simple tap-to-reveal interaction.

### Slice 4 — Mac Menu Bar Passive Display
Menu bar cycles through letters/words on a timer, phonetics fade in after 3 seconds.

### Slice 5 — CloudKit Sync
Sync seen-count state across devices so Watch and Mac stay aligned with iPhone.

---

## Starting Content Set

10 letters (most frequent) + 5 Batumi words = 15 items for Milestone 1.

**Letters:**
ა (a), ბ (b), გ (g), დ (d), ე (e), ვ (v), ი (i), თ (t), კ (k'), მ (m)

**Batumi words:**
ბათუმი (Batumi), ბულვარი (Boulevard), კაფე (Café), ღვინო (Wine), გამარჯობა (Hello)

---

## Manual Testing

### Watch Detail Screen (Slice 1)
1. Select scheme **GeorgianReaderWatch Watch App**, destination **Apple Watch Series 11**
2. Press ▶ Run
3. Georgian letter appears immediately on launch
4. Tap to reveal → romanization and context appear
5. Tap Next → advances to next item with haptic click
6. 🔊 button → audio (works on real Watch; simulator usually silent)

### Watch Complication (Slice 2)
1. Select scheme **GeorgianComplicationExtension**, destination **Apple Watch Series 11**
2. Press ▶ Run (this registers the complication with the system)
3. Long-press the watch face in the simulator → Edit
4. Tap a complication slot → scroll to find **Georgian Reader**
5. Try: Circular slot (large letter), Rectangular slot (letter + romanization), Corner slot (letter with label)
6. Exit edit mode → Georgian letter or word appears on the face
7. Item cycles every 2 hours based on epoch time — deterministic across devices

---

## Stop Points — Ask Before Continuing

- **Before Slice 5 (CloudKit):** confirm the exposure loop feels right across all three devices first
- **Before FSRS:** confirm 2–3 weeks of real usage data exists
- **Before camera:** confirm the exposure loop is genuinely useful in daily life
- **Before any backend:** confirm one of the conditions in CLAUDE.md is met

---

## Not In This Plan

- FSRS or intelligent scheduling
- Custom backend / API / database
- Camera / phonetic overlay
- Live Activities, Siri, Spotlight
- Full 33-letter curriculum
