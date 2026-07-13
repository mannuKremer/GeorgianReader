# Georgian Reader — Product Bible

> This document is the single source of truth for every product and technical decision in Georgian Reader. Read it before writing code, before designing a screen, before adding a feature. Challenge it when you have better ideas. Update it when the product evolves.

---

## Vision

**Georgian Reader trains eyes and ears to recognize Georgian text until reading feels natural and automatic — then quietly gets out of the way.**

The city is the classroom. The day is the curriculum. Success is the day the app is no longer needed.

This product exists because Georgian script looks impenetrable to newcomers, but it doesn't need to. Georgian is completely phonetic — every letter maps to exactly one sound, with no exceptions. Learning to read Georgian is not a language learning problem. It is a symbol decoding problem. And symbol decoding is a bounded, achievable task that the right product can solve in weeks, not years.

No product has been built specifically for this. Existing Georgian learning apps treat reading as secondary to speaking. Georgian Reader treats reading as the entire product.

---

## Origin & Philosophy

Georgian Reader was not designed to validate a startup idea. It was built to solve a real problem for one real user: someone living in Batumi who wants to stop feeling functionally illiterate in their own city.

This origin is a strength, not a limitation. Building for one real, specific, demanding user produces better products than building for an imagined average user. Every curriculum anchor, every content decision, and every interaction pattern in the MVP should be evaluated against one question: **does this help someone living in Batumi read Georgian more comfortably today?**

If the product succeeds for that one user, it will succeed for tourists, expats, digital nomads, and anyone learning to navigate Georgia. The principles that make it work for a resident of Batumi are the same principles that make it work for a tourist in Tbilisi — the context changes, the product logic does not.

**Build for one real user first. Design so it can scale to everyone else.**

### The Product Should Become Unnecessary

Most learning apps optimize for engagement. Georgian Reader optimizes for **independence**.

The goal is not to keep users inside the app. The goal is to make them capable of reading Georgian without the app. When Mannu can walk down Ninoshvili Street and read the shop signs without thinking, Georgian Reader has succeeded — even if he never opens it again.

This is not a bug. It is the product's highest achievement.

There is a productive tension here worth naming: "become unnecessary" and "daily companion" seem to pull in opposite directions. The resolution is this — the product's presence should be ambient enough that it never feels like an obligation, and unobtrusive enough that graduating from it feels natural rather than abrupt. The Watch complication can stay on someone's watch face forever, showing a Georgian word every few hours, adding zero friction to their day. That is not dependence. That is ambient learning that never outstays its welcome.

**The product optimizes for the user's independence, not for the product's retention.**

### The Learning Loop Is the Product

The MVP exists to validate one loop:

1. Learn or review something briefly on iPhone
2. The Watch and Mac quietly expose the same material throughout the day
3. Encounter Georgian text in the real world
4. Successfully read something that was unreadable yesterday
5. That success creates motivation to continue

If this loop works reliably, the product works. Every feature that doesn't serve this loop is a distraction. Every feature that strengthens any step of this loop is worth building.

---

## What This Product Is Not

Defining scope is as important as defining vision.

- **Not a Georgian language course.** Grammar is out of scope. Vocabulary is only relevant when it accelerates reading recognition.
- **Not a translation app.** We teach users to read Georgian phonetically, not to understand it semantically. `ბათუმი → Ba-tu-mi`, not `ბათუმი → a city on the Black Sea coast`.
- **Not Duolingo for Georgian.** No gamification scaffolding, no streak-or-die mechanics, no points economy. Those systems are optimized for engagement metrics, not learning outcomes.
- **Not optimized for time-in-app.** A user who opens Georgian Reader for two minutes, then goes outside and reads three signs, has had a better session than a user who spent thirty minutes in the app. The product should behave accordingly.
- **Not a replacement for immersion.** The product accelerates the moment when the real world becomes comprehensible. Immersion takes over from there.

---

## Who We Are Building For

### First: One Real User

The first user is someone living in Batumi who encounters Georgian text every day — on street signs, bus stops, restaurant menus, supermarket shelves, building names — and cannot read any of it. They are not a tourist passing through. They are embedded in the city and want to feel capable within it.

This user has high standards. They will know immediately whether the product is genuinely useful or merely well-designed. They will use it every day or not at all. Building for them means building something that actually works, not something that looks like it works.

### Then: Everyone Like Them

- A tourist spending two weeks in Tbilisi who can't read a menu or street sign
- A digital nomad who moved to Batumi and feels excluded from public information
- An expat who has lived in Georgia for months and still can't read a bus stop
- A traveler planning a trip who wants to arrive already capable of basic reading

**The common thread:** They want to stop feeling lost. They do not want to become Georgian speakers. The moment they can read a street sign without thinking — that is success.

**Implication:** The product must deliver a recognizable win within the first five minutes of use. Not a promise of future fluency. An actual, immediate, emotionally satisfying reading experience.

---

## The Science Behind This Product

Understanding why Georgian Reader works differently requires understanding the cognitive science of reading.

### Reading Fluency Is Not Memorization

There are two kinds of knowledge: declarative ("I know that ბ = b") and procedural ("I see ბ and produce /b/ automatically, without thinking"). Flashcards build the first. Reading fluency requires the second.

The cognitive process of converting declarative knowledge into automatic perceptual skill is called **perceptual learning**. Research by Philip Kellman at UCLA and others shows that perceptual fluency is best trained through rapid recognition practice — thousands of exposures at increasing speed — rather than deliberate study. The brain learns to read the same way it learns to catch a ball: through volume and repetition, not conceptual explanation.

**Implication:** The core learning mechanic is timed recognition, not flashcards. Flashcards have a role — they are useful for initial introduction — but they should not be the center of the experience.

### The Spacing Effect

Distributed practice is dramatically more effective than massed practice. Ten 3-minute sessions across a week produce more learning than one 30-minute session. This is one of the most robust findings in cognitive psychology.

**Implication:** The product is designed around many small interactions throughout the day, not a daily lesson. The Watch micro-interaction at 2pm is learning. The menu bar word at 4pm is learning. The iPhone session at 9am is learning. Together, they create a distributed practice schedule the user never has to think about.

### The Testing Effect

Retrieving information from memory strengthens memory more than re-reading it. Even wrong answers strengthen learning more than passive exposure. The act of attempting recall — regardless of outcome — is itself the learning event.

**Implication:** Almost every interaction should require the user to produce a response, even a tiny one. Passive exposure contributes, but active retrieval is more powerful. The balance between passive exposure and active challenge should be calibrated per platform — the menu bar leans passive, the Watch leans active, the iPhone is the primary active training ground.

### The Phonological Loop

Working memory has a verbal rehearsal loop (Baddeley's phonological loop) that processes language sounds. When visual symbols are paired with their sounds during learning, both the visual and auditory memory traces are created simultaneously, making recall faster and more durable.

**Implication:** The deepest goal of Georgian Reader is not symbol recognition. It is the development of automatic inner speech — the moment a user sees `ბათუმი` and hears "Ba-tu-mi" in their mind without conscious effort. Audio is the mechanism that builds this. It is not a feature. It is a neurological tool.

### Contextual Variability

Learning items in varied contexts — different fonts, sizes, word positions, visual environments — produces faster generalization than learning in a single context. A letter learned only in one font, in one word, will be harder to recognize in the wild.

**Implication:** The curriculum should expose letters in multiple contexts: isolated, in common words, in real place names, eventually in photographs of actual signs. Variety is not aesthetic. It is pedagogical.

### The 85% Rule

Learning is fastest when the task difficulty produces approximately 85% success. Too easy: no new information is acquired. Too hard: frustration and avoidance. The system should dynamically calibrate difficulty to maintain this range.

**Implication:** The SRS algorithm must be the brain of the product. A well-tuned scheduler — FSRS (Free Spaced Repetition Scheduler, the current state of the art, outperforming SM-2) — should control what gets shown next across all platforms.

---

## The Georgian Reading Opportunity

A specific property of Georgian makes this product unusually achievable: **the script is completely phonetic**. Every letter has exactly one sound. There are no silent letters, no context-dependent pronunciation, no irregular spellings. If you know the 33 letters, you can read anything — even words you have never seen before.

This is fundamentally different from learning to read English, French, or Mandarin. It is closer to learning to read music notation, or the International Phonetic Alphabet. The task is bounded and learnable.

Furthermore, Georgian letter frequencies follow a power law. The five vowels (ა, ე, ი, ო, უ) plus approximately ten high-frequency consonants cover roughly 80% of characters in everyday text. A user who knows 15 letters can read most street signs.

**Implication:** The curriculum should be organized by letter frequency, not alphabetical order. The first session should give users the tools to read something real by the end of it — not promise that they'll be able to read eventually.

---

## Curriculum Design

### The First Session

Never start with "here is the Georgian alphabet." Start with where the user is.

For a user in Batumi: show them `ბათუმი`. Say: "This is the name of your city. Let's learn to read it." Teach the six letters in that word. By minute three, they decode a word they see on signs every day. This is the hook — not a promise of future ability, but an immediate, real reading experience.

The first session should:
1. Start with the user's city — Batumi for the MVP
2. Teach the letters in a word they recognize
3. End with them successfully decoding that word phonetically, with audio
4. Schedule the first review to happen within 20 minutes

### Letter Introduction Order

Letters should be introduced in frequency order, not alphabetical order.

**Approximate frequency order for curriculum:**
`ა` `ე` `ი` `ო` `ნ` `რ` `ს` `თ` `ლ` `მ` `უ` `კ` `გ` `ვ` `დ` `ბ` `შ` `ხ` `ფ` `ც` `ჩ` `წ` `ტ` `ჯ` `ქ` `ყ` `ძ` `ჭ` `ღ` `ზ` `ჰ` `ჟ` `პ`

The first ten letters cover the majority of common Georgian text. A user who knows these ten can navigate most of Batumi on foot.

### Batumi-First Content

For the MVP, the curriculum is anchored in Batumi. This is not a compromise — it is the correct approach. Real, specific content creates stronger memory anchors than generic examples. Words the user sees every day are more valuable than words chosen for pedagogical convenience.

**Priority anchors for the Batumi curriculum:**

| Georgian | Transliteration | Where you see it |
|---|---|---|
| ბათუმი | Batumi | Everywhere |
| ბულვარი | Boulevard | The main seafront promenade |
| რუსთაველი | Rustaveli | Major street, found in every Georgian city |
| მაღაზია | maghazia | Shop / store |
| კაფე | kafe | Café |
| რესტორანი | restorani | Restaurant |
| ბანკი | banki | Bank |
| ფარმაცია | pharmatsia | Pharmacy |
| ავტობუსი | avtobusi | Bus |
| სუპერმარქეტი | supermarqeti | Supermarket |
| გასასვლელი | gasasvleli | Exit |
| შესასვლელი | shesasvleli | Entrance |
| ღია | ghia | Open |
| დახურულია | dakhurlia | Closed |
| ნინოშვილი | Ninoshvili | Major street in Batumi |

These words appear in the real world constantly, which means the SRS loop is reinforced by the environment — the city itself becomes part of the review cycle.

**Post-MVP expansion:** The same content model extends to Tbilisi (metro station names, Rustaveli Avenue, Vake district), then Kutaisi, then all of Georgia. The Batumi curriculum is not a limitation. It is the template.

### The Three Phases

**Phase 1 — Foundations (Days 1–7):** Top 15 letters by frequency. By the end of this phase, the user can decode approximately 80% of characters in everyday Georgian text, including most signs in Batumi.

**Phase 2 — Completion (Days 8–21):** The remaining 18 letters, introduced at 1–2 per day alongside review of established letters. All 33 letters enter the scheduler.

**Phase 3 — Fluency (Week 3 onward):** No new letters. The curriculum shifts to word-level recognition, increasing reading speed, and real-world confidence. This is when the camera feature, introduced post-MVP, becomes the primary growth vector.

---

## Platform Architecture

Each platform has a distinct pedagogical role. The experience is not duplicated across devices — the platforms form a system.

### iPhone — The Studio

The iPhone is where new learning happens and where deep practice occurs. It is the only platform with sessions. It also carries its own ambient layer: the home screen widget (see Widgets below) provides passive letter exposure between sessions — active learning in the app, quiet reinforcement on the home screen.

**Timed Recognition Drills** (primary mechanic)
A Georgian letter or word appears. Two or three transliteration options appear. The user taps the correct one. The system measures response time in milliseconds. This is perceptual learning training.

Unlike flashcards, timed drills build speed, not just accuracy. The goal is not "can you identify ბ" but "can you identify ბ in under 300ms without thinking."

**Reading Speed Graph**
The primary progress visualization. A graph of recognition latency declining over days and weeks. Visceral, biological evidence that the brain is changing. More motivating than any points system because it is true.

**Session Length**
Three to seven minutes. Never longer. The spacing effect tells us that more frequent, shorter sessions beat fewer, longer ones. The app should end sessions, not extend them.

**Audio**
Every letter reveal includes pronunciation (Georgian TTS via AVSpeechSynthesizer, available iOS 16+). Audio plays automatically on reveal — no tap required. During timed drills, audio plays after the answer, not before or during, to avoid bypassing the recognition challenge.

**Camera Reading Mode** *(post-MVP — first feature after MVP)*
The user points their iPhone at any Georgian text and the app overlays phonetic transliteration directly on the text, character by character. Not translation. Not meaning. Sound only.

```
ბათუმი
Ba · tu · mi
```

This is the product's identity feature and the literal realization of "the city is the classroom." It is not in the MVP because the core learning loop can be validated without it — Mannu will encounter Georgian in Batumi every day without needing the camera to bridge the experience. However, it should be the first feature built after the MVP is validated, because it dramatically accelerates real-world transfer and makes the product's value proposition immediately visible to any new user.

---

### Apple Watch — The Reflex Trainer

The Watch is not a learning device. It is an automaticity trainer. Its job is to take letters and words the iPhone has introduced and make them effortless through micro-repetition.

**The interaction model:**
One moment. One question. Two options. One tap. Two seconds.

A Georgian letter or word appears. Two romanization options appear below it. The user taps one. Haptic feedback confirms right or wrong. The whole interaction takes under five seconds.

**This is not a session.** There is no streak to maintain, no score to accumulate, no "complete your Watch workout." It is a single moment that could happen at any point in the day — waiting for coffee, in an elevator, checking the time.

**Watch Face Complication**
A Georgian letter or word sits on the watch face at all times, changing every two to three hours. A person glances at their watch approximately 80 times per day. That is 80 passive micro-exposures with zero effort and zero friction. This is the Watch's most powerful contribution — ambient exposure that costs nothing and asks nothing.

**What the Watch does NOT do:**
- Introduce new letters (that is the iPhone's job)
- Track streaks or scores
- Send "time to study" reminders
- Run sessions
- Show progress (that is the iPhone's job)

**Audio on Watch:**
Haptic feedback is the primary channel. Audio plays only if the user is wearing headphones — never through the Watch speaker in public.

---

### macOS Menu Bar — The Ambient Layer

The menu bar's greatest strength is passive presence. Users spend hours at their Mac every day. The menu bar has access to peripheral attention throughout the workday without ever demanding it. This is the platform where ambient exposure is most natural — and most powerful.

**Primary mode: Passive Exposure**
Every 30–45 minutes, a Georgian word appears briefly. The phonetics appear after three seconds, then everything fades. No action required. No click needed. The user is not interrupted. This mirrors how people absorb ambient language in an immersive environment — not through study, but through repeated effortless exposure.

**Secondary mode: Occasional Micro-Challenge**
Infrequently — not more than once per hour, and only if the user has not recently been interrupted — the menu bar presents a quiet two-second challenge: a letter with two romanization options. A click confirms the answer. If ignored, it fades with no consequence and no badge. Micro-challenges should feel like an optional moment, never like a quiz application.

The ratio should strongly favor passive exposure. If the menu bar ever starts to feel like a notification center or a quiz app, that is a failure of philosophy.

**What the menu bar should never do:**
- Demand attention with badges or animations
- Play audio automatically (the user may be in a meeting or on a call)
- Open a window or interrupt workflow
- Show a "resume your session" prompt
- Make the user feel they missed something by not responding

**Audio on Mac:**
Off by default. Optionally enabled for phonetic pronunciation on reveal. Never automatic.

---

### Notifications — The Lesson IS the Notification

A Georgian Reader notification never says "Time to study." The notification itself is the study.

**Format:**
```
ბათუმი
```

Nothing else. The user sees it. They try to read it. They tap to reveal:

```
Ba · tu · mi
```

The notification IS the interaction. No app open required. No context switch. The learning event happens in the notification tray.

**Volume:** Two to three per day maximum. Enough to feel like gentle presence. Never enough to feel like nagging.

**Future — contextual timing:**
Notifications become aware of context over time. Near a restaurant → a food word. Afternoon review → a letter due for reinforcement. The OS already knows context. The product should eventually use it.

---

### Widgets

The home screen widget is the iPhone's passive exposure layer — the counterpart to the Watch complication and the Mac menu bar. The iPhone app itself is the active training ground; the widget quietly exposes the current letter without asking for anything.

**Home Screen small and medium — implemented:** A Georgian letter from the shared GeorgianCore curriculum, rotating every two hours on the same schedule as the Watch complication and Mac menu bar (so every ambient surface shows the same letter at the same moment). The small widget shows the letter with its romanization as a quiet hint; the medium widget adds the letter name, romanization, and an example word. Tapping the widget deep-links into that letter's detail view in the iPhone app, where pronunciation plays.

**Future widgets:**

**Home Screen (large):** Word of the Day — a Batumi word or place name, its phonetics. Changes every morning.

**Home Screen (medium):** Reading speed trend — a sparkline of response time over 7 days. Honest, biological progress.

**Lock Screen:** A single Georgian letter or short word. Visible every time the user checks the time.

---

### Future Platforms

**Dynamic Island:** A letter or word that lives quietly during active sessions.

**Live Activities:** During a future camera session, a Live Activity shows real-time phonetic identification.

**Siri / Shortcuts:** "Show me today's Georgian words." "How fast am I reading?" — queries that surface content without opening the app.

**Spotlight:** Georgian words indexed so they appear in search results.

---

## Audio Philosophy

Audio is not a feature. It is a neurological binding mechanism.

The brain builds reading fluency partly through the phonological loop — a working memory system that rehearses language sounds. When visual symbols are paired with their correct sounds during learning, both traces are created simultaneously: the user sees `ბ` and simultaneously builds the auditory memory of /b/. Over time and repetition, this connection becomes automatic inner speech. The user sees `ბათუმი` and hears "Ba-tu-mi" in their mind without conscious effort — not as a translation, but as a reflex.

This is the deepest goal of Georgian Reader: not that users can identify Georgian letters, but that they begin to hear Georgian when they read it.

**Audio rules across platforms:**

1. **Audio plays on reveal, not on challenge.** During a recognition challenge, audio would give away the answer. It confirms the correct sound after the user has attempted recognition.

2. **Audio is never gated behind a tap.** On iPhone, pronunciation plays automatically on reveal. Users should not have to request it.

3. **Audio respects context.** Off by default on Mac. Watch-only in headphones. iPhone respects silent mode.

4. **In high-speed drill mode, audio follows the session.** During rapid timed drills, per-card audio would slow the experience and break the perceptual fluency training. Audio plays in a review phase after the drill, not between each card.

5. **Pre-render common words.** The 33 letters and the top 100 Batumi anchor words should have pre-rendered audio files, eliminating synthesis latency on the first play.

---

## Measuring What Matters

### Primary Metric: Recognition Speed

Recognition speed — the average time in milliseconds from when a letter or word appears to when the user correctly identifies it — is the honest measure of reading fluency. A graph of this speed declining over weeks is visceral proof of cognitive change.

This metric is:
- **Objective:** milliseconds don't lie
- **Motivating:** watching the curve fall is compelling without any gamification
- **Aligned with the actual goal:** fast, automatic recognition is the definition of reading fluency

### Supporting Metrics

**Decodable words:** The total number of Georgian words the user has successfully decoded. "You can now read 340 Georgian words" is more meaningful than "You have completed 8 lessons."

**Retention score:** Accuracy on items last seen seven or more days ago. High retention at long intervals means durable learning, not short-term cramming.

**Real-world reads** *(post-MVP):* Number of camera sessions where the user attempted to read Georgian text in the real world. A leading indicator of genuine learning transfer.

### What NOT to Measure (or Display Prominently)

- Time spent in the app
- Lessons completed
- Cards reviewed
- Points or experience

These metrics are easy to game and misaligned with actual reading ability. A user who spends 30 minutes on flashcards may learn less than a user who does two 3-minute timed drills. Measure outcomes, not activity.

**Streak:** Acceptable as a secondary motivator, but never the primary emotional hook. Missing a day should feel like a minor interruption, not a failure. The product is not designed to create anxiety.

---

## Design Principles

**1. The product succeeds when it becomes unnecessary.**
Every design decision should ask: does this make the user more capable, or more dependent? Optimize for the former. The user who graduates from the app after two months is a success story, not churn.

**2. The learning loop is the product.**
Learn briefly → Watch and Mac reinforce → real world validates → motivation to continue. Every feature that strengthens this loop is worth building. Every feature that doesn't serve it is a distraction.

**3. Be a daily companion, not a daily obligation.**
The product should quietly accompany the user throughout the day. It should never demand attention, create guilt for inactivity, or optimize for time-in-app. When it fades into the background of daily life, that is success.

**4. Every interaction completable in under ten seconds.**
If an interaction takes longer, it belongs in an iPhone session, not in a Watch interaction or notification.

**5. Push users into the real world.**
The product wins when users close it and go read a menu. Real-world reading is not a reward for completing the app — it is the point of the app.

**6. Never interrupt a user who isn't ready.**
The Watch interaction disappears if ignored. The notification fades. The menu bar exposure requires no response. The user's attention is requested, never seized.

**7. Difficulty should feel like just-beyond-reach, never overwhelming.**
Calibrate to ~85% success rate. If a user fails a letter three times in a row, the system should adapt — not repeat the same experience.

**8. Progress should feel biological, not like a score.**
The reading speed graph is a measurement of the user's brain. Frame progress in terms of what the user can now do, not how many points they accumulated.

**9. Audio confirms, never instructs.**
Audio plays after the user has attempted recognition, confirming the sound. It never plays before, which would bypass the recognition challenge.

**10. The city is content.**
Georgian streets, menus, and signs are not the backdrop for the product. They are the product. The Batumi curriculum exists because Batumi is the classroom. Design every feature around real-world Georgian text.

**11. Batumi first, Georgia second, everywhere else later.**
Content and curriculum decisions in the MVP are evaluated by their usefulness to someone living in Batumi. Generalizing too early produces content that is useful to no one specifically.

---

## Scheduling Philosophy

### Milestone 1 — Simple Exposure Engine

The first milestone does not need an intelligent scheduler. It needs a loop that works across devices. Over-engineering the scheduler before the exposure loop is proven is the wrong order of operations.

Milestone 1 uses a simple local exposure tracker:
- A curated set of letters and Batumi words (not all 33 — a focused starting set)
- Track a seen-count and last-seen timestamp per item
- Prioritize unseen items first; among seen items, prefer those encountered least recently
- No intervals, no stability modeling, no forgetting curves

This is sufficient to drive the multi-device exposure experience and can be implemented in under 100 lines inside `GeorgianCore`. All three platforms consume it identically.

### Future — FSRS

Once the exposure loop is validated and the product is used daily, replace the simple tracker with FSRS (Free Spaced Repetition Scheduler) — the current state of the art in spaced repetition, outperforming SM-2. FSRS models memory stability and retrievability, scheduling each item at the optimal moment to prevent forgetting.

FSRS requires real usage data to calibrate well. Introducing it too early means scheduling against noise. The right moment is after two to three weeks of genuine daily use.

---

## Synchronization Architecture

### No Custom Backend

There is no custom server, no API, no hosted database, and no authentication system. The product is Apple-ecosystem only, and the Apple ecosystem provides everything needed without building infrastructure.

A custom backend becomes worth reconsidering only if the product expands to Android, Web, teams, or requires server-side analytics or multi-platform accounts. Until one of those conditions is true, adding a backend creates cost, complexity, and maintenance burden with no user benefit.

### CloudKit

CloudKit is the synchronization layer. It is free for users, integrated with iCloud identity, end-to-end encrypted, and purpose-built for exactly this use case — syncing structured data across a single user's Apple devices.

**Milestone 1 — what to sync:**
- Exposure counts and last-seen timestamps per letter and word
- Which items have been introduced (so Watch and Mac show only seen letters)
- Basic preferences and audio settings

**Local only (not synced in milestone 1):**
- In-progress session state
- Detailed per-interaction timing data

**Milestone 2+ — additional synced state:**
- Recognition speed history (for the progress graph)
- FSRS scheduling data when introduced

Synchronization should be invisible. The user should never see a sync indicator, conflict dialog, or loading state. If a sync fails, local state is authoritative and CloudKit catches up.

---

## Milestone 1 — The Exposure Loop

Milestone 1 is not an MVP in the traditional sense. It is a proof of loop: does seeing and hearing Georgian repeatedly across all three Apple devices, throughout a real day in Batumi, feel natural and useful?

If yes, the product works. Everything else — smarter scheduling, camera mode, progress modeling, FSRS — comes after.

**The loop to prove:**
See Georgian on iPhone → hear it pronounced → Watch and Mac show the same letters and words throughout the day → encounter Georgian text in Batumi → recognize something → feel the loop working.

### GeorgianCore (shared package)

- A curated starting set: the 10 most common letters plus 15–20 Batumi-anchored words
- Simple exposure engine: seen-count + last-seen timestamp per item, unseen items first
- Audio data for every item in the starting set
- Basic exposure logging (local `UserDefaults` for Milestone 1)

### iPhone

- Display letters and words from the starting set with pronunciation
- Two interaction modes: passive reading (see letter → hear sound → see romanization) and simple recognition (see letter → tap the correct sound from two options)
- Audio plays automatically on reveal
- Basic local log of what has been seen and how many times
- Home screen widget (small and medium): the current letter with its romanization, sourced from shared GeorgianCore data, rotating every two hours in sync with the Watch complication and Mac menu bar, deep-linking into the letter's detail view

### Apple Watch

- Show a letter or Batumi word
- Haptic + audio confirmation on interaction
- Watch face complication: a letter or word that changes every few hours
- Reads exposure state from CloudKit (only shows introduced letters)

### macOS Menu Bar

- Passive word cycling every 30–45 minutes: Georgian word appears, phonetics fade in after 3 seconds, both fade out
- No mandatory interaction required
- Infrequent optional micro-challenge (once per hour maximum, ignorable with no consequence)

### CloudKit Sync (minimal)

- Sync the exposure state (seen-counts, introduced letters) so Watch and Mac stay aligned with iPhone
- No custom server. No authentication system. iCloud identity only.

### Explicitly out of Milestone 1

- FSRS or any interval-based scheduling
- Camera / phonetic overlay
- Timed recognition drills with millisecond measurement
- Reading speed graph
- Lock Screen widgets and Live Activities (the home screen letter widget is implemented — see Widgets)
- Location-aware notifications
- Full 33-letter curriculum

### After Milestone 1 is proven — in priority order

1. **Camera phonetic overlay** — the identity feature; first thing built after the loop is validated
2. Timed recognition drills + reading speed graph
3. Full 33-letter curriculum
4. FSRS scheduling (requires 2–3 weeks of real usage data to calibrate)
5. Remaining widgets (Word of the Day, reading speed trend) and Lock Screen extensions
6. Location-aware notifications

---

## What Would Make Users Recommend This

The product earns a recommendation when a user has a moment they want to share.

That moment is not "I completed a 7-day streak." It is: **"I was walking down Ninoshvili Street today and I just read the signs. Without thinking."**

Every product decision should be evaluated by whether it makes that moment arrive faster, feel more satisfying, and be more worth telling someone about.

The camera feature, once built, will be the most shareable version of that moment — pointing a phone at a Georgian sign and watching the phonetics appear. But the moment itself is available long before the camera exists. The curriculum, the loop, the ambient reinforcement — all of it is in service of that one instant of recognition.

Build toward that moment.

---

*This document is a living product bible, not a frozen specification. When a product decision conflicts with this document, update one of them — don't let them silently diverge. The principles here should become more refined over time, not more rigid.*
