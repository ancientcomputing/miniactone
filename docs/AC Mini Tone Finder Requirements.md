# AC Mini Tone Finder: Requirements

Dec 5, 2026 · @Ben Chong · updated Dec 6, 2026 (Saved screen)

## Overview and goals

An iPhone app that turns a song name (typed, picked or Shazamed) into knob settings for one amp: the Vox AC Mini. The core idea is that the app never asks a model to invent knob numbers. Models describe the tone; a calibrated, deterministic table turns the description into knob positions.

**Goals**

- Any song in, AC Mini settings out, in under 3 seconds for known songs.
- Works offline for the bundled library; no subscription and no per-request server cost.
- Every result says where it came from (verified, researched, or best guess) and what the amp cannot do (fuzz, delay, chorus).
- Settings are calibrated by ear on a real AC Mini, not guessed from specs.

**Non-goals for v1**

- Other amps, pedals or multi-effects units. The data model should allow them later.
- Audio analysis of the recording itself.
- Tabs, lessons or a tuner.
- Bluetooth or MIDI control. The AC Mini has none.

## The amp: Vox AC Mini

The AC Mini is a 10 W solid-state combo with a 3 inch speaker, an all-analog "Dynamic Response Circuit", built-in digital spring-style reverb, aux in and headphone out ([B&H](https://www.bhphotovideo.com/c/product/1993069-REG/vox_acmini_ac_mini_10w_combo.html), [Premier Guitar](https://www.premierguitar.com/news/vox-ac-mini-amplifier)). The app models five controls:

| Control | Type | App representation | Notes |
| --- | --- | --- | --- |
| Gain | Knob | Clock position, 7:00 to 5:00, half-hour steps | Main driver of breakup |
| Tone | Knob | Clock position | Single tone control: dark to bright |
| Volume | Knob | Clock position or "to taste" | Master level; shown as a range for home volume |
| Reverb | Knob | Clock position | Spring-style ambience |
| Boost | Switch | On / off | Pushes the preamp into overdrive |

- Internally every knob is a number 0.0 to 10.0; the UI renders it as a clock position (0 = 7:00, 5 = 12:00, 10 = 5:00).
- Gain and Boost interact. The calibration table (below) stores both, never one derived from the other.
- The amp's ceiling is classic rock and punk crunch. Anything heavier maps to "closest you'll get" plus a pedal suggestion.

## Core UX

One main screen: a search field on top, the AC Mini panel in the middle, the explanation below.

1. **Find the song.** Type with autocomplete (MusicKit catalog search), tap "Listen" (ShazamKit), or pick a sound chip (Pure clean, Edge of breakup, Blues overdrive, Warm lead, Santana lead, Classic rock crunch, Punk, Heavy crunch, and Surf as a full-width last row).
2. **See the panel.** A skeuomorphic AC Mini panel animates to the settings: four knobs with clock labels and a Boost LED.
3. **Read why.** One line on the tone ("Chimey, slightly broken-up rhythm, Vox-ish already"), the source badge (Verified, Researched, Best guess), pickup and guitar volume tips, and what the amp cannot do ("Original uses a fuzz pedal; Boost gets you partway").
4. **Nudge it.** Three controls: Cleaner/Dirtier, Darker/Brighter, Drier/Wetter. Each moves the knobs through the same mapping, not freehand.
5. **Part toggle.** Rhythm / Lead when the song has both.
6. **Save.** Star a song to add it to Favorites. "I ended up at..." saves a named tone: the user names it (prefilled with the song or sound name) and enters their final knob positions, switches and optional volume. There is no thumbs up/down: with no backend, nothing would collect it.

Tabs: Sounds, Songs, Saved, Settings (guitar type: single-coil / humbucker / P90, which shifts Tone and Gain offsets; CSV export; About).

**Saved screen.** Tapping the Saved tab opens a full-screen view with its own bottom bar instead of the tab bar: ← (back to the previous tab), My tones, Favorites. It reopens on whichever list was used last.

- **My tones:** the user's saved tones, newest first. Each row shows the name, what it is for (song and artist, or preset sound) and a settings summary. Tapping one shows the panel with its settings, a link to the song, Edit (the same form as "I ended up at...", editing in place) and Delete. Swipe to delete.
- **Favorites:** starred songs; tap to open the song, swipe to remove.
- On a song or sound screen that already has a saved tone, a Yours / Suggested switch shows it, with "Edit my tone" and "Delete this tone".

## Song to knob settings: the translation pipeline

The knowledge ChatGPT used lives in big frontier models, not in a phone. The app gets it three ways: distill it offline into a bundled library, research unknown songs live with web search, and fall back to an on-device guess. All three produce the same amp-agnostic **ToneProfile**, and one deterministic mapper turns that into AC Mini knobs.

&#91;embedded content: song-to-knobs pipeline · 4 knowledge tiers, 1 mapper\]

Every tier ends in the same ToneProfile, so only the mapper and its calibration table know anything about the AC Mini.

### Rule: models describe, the table translates

No model ever outputs knob positions. Reasons:

- Asked twice, an LLM gives different numbers for the same song.
- The AC Mini came out in late 2026, after most models' training data, so no model knows how its knobs behave.
- "Gain at 2 o'clock" means different things on different amps. Only calibration on the real amp fixes that.

### Layer 1: song resolution

- Input: free text, a MusicKit pick, or a ShazamKit match.
- Output: canonical `SongRef` (title, artist, year, genre, MusicKit ID, ISRC when available).
- MusicKit metadata (genre, release year) feeds the fallback guess in tier 4.

### Layer 2: tone knowledge (four tiers, first hit wins)

| Tier | Source | When used | Badge |
| --- | --- | --- | --- |
| 1 | Bundled tone library, distilled offline | Song is in the library | Verified (Ben checked by ear) or Library |
| 2 | Local cache of past research | Song researched before on this device | Researched |
| 3 | Live research: web search + extraction | Online, not in library | Researched |
| 4 | On-device model guess from title, artist, genre, year | Offline, or research found nothing | Best guess |

**Tier 1: the offline distillation (this is how we "get ChatGPT's knowledge").**

1. Build a seed list of about 2,000 to 5,000 guitar songs most likely to be searched (classic rock, blues, indie, punk, pop guitar staples).
2. A batch script on the Mac runs each song through a frontier model (Claude API) with web search turned on, asking only for a ToneProfile in strict JSON, with the sources it used.
3. A second pass flags low-confidence or conflicting results.
4. Ben spot-checks by ear on the AC Mini; checked songs get `verified: true`.
5. Ship as a bundled SQLite file (a few MB) and update it over the air from a static file on thisbrain.ai. No server logic.

**Tier 3: live research for songs not in the library.**

1. Query a search API (Exa or Tavily, as in WineNoob) for "\<song> \<artist> guitar tone amp rig rundown".
2. Pass the top 5 snippets plus the SongRef to a model with guided generation that fills in a ToneProfile. Default: Apple Foundation Models on-device; option: Apple PCC or a cloud model for harder cases.
3. Cache the result locally. Later, optionally send anonymised song IDs that missed tier 1 to the server, so the next library build covers them.

**Tier 4: best guess.** Same guided generation, but the input is only metadata. The on-device model's own song knowledge is thin, so its output is limited to a style archetype plus small adjustments, and the badge says Best guess.

### Layer 3: the ToneProfile (amp-agnostic)

```swift
@Generable struct ToneProfile {
  @Guide(.anyOf(["clean", "edgeOfBreakup", "crunch", "overdrive", "highGain", "fuzz"])) var drive: String
  @Guide(.range(0...10)) var driveAmount: Int      // within the drive class
  @Guide(.range(0...10)) var brightness: Int
  @Guide(.range(0...10)) var ambience: Int         // reverb/room
  @Guide(.anyOf(["rhythm", "lead", "both"])) var part: String
  var pickup: String                                // neck / middle / bridge
  var effectsNotOnAmp: [String]                     // fuzz, delay, chorus, wah...
  var originalRig: String?                          // e.g. "Vox AC30, Rickenbacker 12-string"
  var oneLineDescription: String
  @Guide(.range(0...10)) var confidence: Int
}
```

The same struct works for any future amp, which keeps the knowledge layer separate from the AC Mini.

### Layer 4: the AC Mini mapper (deterministic Swift)

1. Pick the calibration anchor for `drive` (see the calibration table below).
2. Move Gain within the anchor's range by `driveAmount`.
3. Set Tone from `brightness`, offset by guitar type (humbuckers: +1 Tone; single-coils: -0.5).
4. Set Reverb from `ambience`, capped so it never washes out at home volume.
5. Boost comes from the anchor; `highGain` and `fuzz` force Boost on and add a "closest you'll get" note.
6. Volume is always "to taste", with a suggested range.
7. Nudge controls change ToneProfile fields by 1 step and re-run the mapper, so nudges and initial results always agree.

The mapper is pure, unit-tested code. Changing calibration never needs a model or a new library.

## Data model and calibration table

The calibration table is the product's core asset. Values below are starting points only; Ben replaces them after dialing each anchor in on the real amp.

| Anchor (drive class) | Gain range | Tone | Reverb | Boost | Reference songs for tuning |
| --- | --- | --- | --- | --- | --- |
| clean | 8:00 to 10:00 | 1:00 | 11:00 | Off | to pick |
| edgeOfBreakup | 11:00 to 1:00 | 12:00 | 10:00 | Off | to pick |
| crunch | 1:00 to 3:00 | 12:00 | 9:30 | Off | to pick |
| overdrive | 11:00 to 2:00 | 12:30 | 9:30 | On | to pick |
| highGain | 2:00 to 4:30 | 1:00 | 9:00 | On | to pick |
| fuzz | 4:00 to 5:00 | 11:00 | 9:00 | On | to pick |

**Stored entities**

- `SongRef`: id, title, artist, year, genre, musicKitID, isrc.
- `ToneProfile`: as in the pipeline section, plus `parts` (rhythm and lead profiles when they differ).
- `LibraryEntry`: songRef, toneProfiles, sources \[URL\], verified (bool), libraryVersion.
- `CalibrationAnchor`: driveClass, gainMin, gainMax, tone, reverb, boost, notes. Shipped as JSON so it can be updated without an app release.
- `UserResult` (a saved tone): name, songRef or preset sound id, guitar type, computed settings, user's final settings, optional volume, date. Stored on device (SwiftData), never uploaded without opt-in.

The user's "I ended up at..." entries are the best calibration data the app will ever get. With opt-in, aggregate them to retune anchors.

## AC30 heritage seed list (research project)

The first 1,000 library songs come from artists with a documented Vox AC30 connection, because the AC Mini is voiced after the AC series and those songs should sound closest on it. The list is in the [AC30 Heritage Seed List sheet](https://claude.ai/artifact/NcZGEy6VNxgvXNAiQiAYfb), one row per song, with a Tone status column to track research.

| Tier | What it means | Artists | Songs |
| --- | --- | --- | --- |
| A: AC30 heritage core | AC30 central to the recorded sound in that era | 13 (Shadows, Beatles 1962-66, Stones, Kinks, Yardbirds, Who, Queen, Rory Gallagher, The Jam, U2, Radiohead, Tom Petty, R.E.M.) | 486 |
| B: Documented AC30 user | AC30 documented in the rig or on a named album | 17 (Oasis, Smiths, Muse, Foo Fighters, Nirvana, Arctic Monkeys and others) | 392 |
| C: Looser link | AC30 in the rig, but tones often heavier than the AC Mini can do | 6 (Green Day, Pearl Jam, Blink-182, Alice in Chains, Matchbox Twenty, Tame Impala) | 122 |

**How the list was built:** artists come from sourced AC30 player lists (Wikipedia, Guitar World, Reverb, Equipboard, Mixdown, PMT); each row links its source. Songs are each artist's best-known guitar tracks, ordered by tier, then artist, then roughly by release.

**Evidence levels:** "Era match" means the source ties the AC30 to that period or album (for example Nevermind, The Resistance, Loveless). "Artist-level" means the artist used AC30s, but not necessarily on that recording. The per-song research pass must confirm or downgrade this.

**Research pass per song (LibraryBuilder):** find rig rundowns and interviews, fill the ToneProfile, record source URLs and confidence, set status to Researched. Ben then plays it on the AC Mini and sets Verified by ear, or Skip if the amp can't get close.

## Tech stack and architecture

| Area | Choice |
| --- | --- |
| App | SwiftUI, iOS 26+, iPhone first |
| Song search | MusicKit catalog search (no Apple Music subscription needed for search) |
| Listen mode | ShazamKit |
| On-device model | Apple Foundation Models with `@Generable` guided generation |
| Live research | Exa or Tavily search API, reusing the LocalLM Lab MCP client |
| Optional cloud model | Apple PCC or Claude API, behind a feature flag |
| Library | Bundled SQLite (GRDB) + OTA updates from a static file on thisbrain.ai |
| Local storage | SwiftData for favorites and user results |
| Offline batch tool | Swift or Python script on the Mac, Claude API with web search, writes the library file |

**Modules (Swift packages)**

- `SongResolver`: MusicKit + ShazamKit to `SongRef`.
- `ToneKnowledge`: tier lookup, research, guided generation to `ToneProfile`.
- `AmpMapper`: `ToneProfile` + `CalibrationAnchor`s + guitar type to `AmpSettings`. No dependencies, fully unit-tested.
- `AmpPanelUI`: the animated knob panel view, reusable for future amps.
- `LibraryBuilder` (Mac command-line tool, not shipped): seed list in, library file out.

**Privacy:** no account, no tracking. Search API calls send only the song title and artist. API keys are kept server-side or via a thin proxy, never in the app binary.

## Quality, evaluation and acceptance criteria

Accuracy is judged against Ben's ears on a fixed test set, not against what a model says.

**Evaluation set:** 100 songs Ben dials in by hand on the AC Mini (spread across all six anchors, plus 20 obscure songs not in the library). Store his settings as ground truth.

**Metrics**

- Drive class matches ground truth on at least 85% of library songs and 70% of non-library songs.
- Gain within 1 hour of clock on at least 80% of songs; Boost state correct on at least 90%.
- Same song, same result, every time (deterministic mapper; cached research).

**Acceptance criteria for v1**

- [ ] Library hit returns settings in under 1 second, offline.
- [ ] Live research returns in under 6 seconds on Wi-Fi, with a visible "Researching..." state.
- [ ] Every result shows a source badge and, where relevant, "not on this amp" notes.
- [ ] Nudge controls never produce a setting outside the knob's range.
- [ ] App works fully offline with the bundled library and tier 4 guesses.
- [ ] `AmpMapper` has unit tests for every anchor and every guitar-type offset.
- [ ] Eval script runs the 100-song set and prints the metrics above.

## Milestones and open questions

**Build order for Claude Code**

1. `AmpMapper` + calibration JSON + unit tests. No UI.
2. `AmpPanelUI`: the animated knob panel with vibe chips only. Ben tunes the anchors on the real amp using this screen.
3. `LibraryBuilder`: batch tool, first 200 songs, review output by hand.
4. `SongResolver` + tier 1 and 4 lookups. First TestFlight.
5. Tier 3 live research + caching.
6. ShazamKit listen mode, nudges, favorites, Saved screen with named tones.
7. Grow the library to 2,000+ songs; run the 100-song eval; App Store.

**Open questions**

- Does the AC Mini's panel print numbers (0 to 10) or only tick marks? Decides whether the UI shows numbers or clock positions.
- How do Gain and Boost interact at low Gain? Needs listening tests before anchors are final.
- Foundation Models needs an Apple Intelligence capable iPhone. Is tier 4 skipped on older phones, or routed to the cloud?
- ~~Free, paid up front, or free with a tip jar?~~ Answered: free, with no In-App Purchases. Version 1.0 shipped on the App Store in December 2026.
- Is there a route to Vox/Korg (official companion app, or listing on their site) once v1 works?
