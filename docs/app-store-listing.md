# App Store listing: MiniACTone

Copy for App Store Connect, version 1.0. Live on the [App Store](https://apps.apple.com/app/mini-ac-tone/id6843457561) since December 2026. Character limits are Apple's; the counts in brackets are for the text as written.

## Trademark rules for this listing

- "Vox" and "AC Mini" are Korg/Vox trademarks. Use them only to say which amp the app works with ("for the Vox AC Mini"), never in the app name, subtitle or keywords, and keep the "not affiliated" line in the description.
- No Vox logos, amp photos or panel artwork in screenshots beyond the app's own drawn panel.

## Name and subtitle

| Field | Text | Limit |
| --- | --- | --- |
| Name | MiniACTone | 30 [10] |
| Subtitle | Knob settings for any song | 30 [26] |

If "MiniACTone" is taken, fallback: "MiniACTone: Amp Tone Finder" [27].

## Promotional text (can change without a new build)

> Dial in a sound in seconds: pick a style or one of 1,000 songs, see exactly where to set each knob, then save the tone you ended up with.

Limit 170 [137].

## Description

> MiniACTone shows you where to set the knobs on your Vox AC Mini for the sound you're after.
>
> PICK A SOUND
> Nine starting points, from Pure clean and Edge of breakup to Santana lead, Punk, Heavy crunch and Surf. Each one shows Gain, Tone, Reverb, the Clean/Drive mode and Boost on a drawn amp panel, with songs to try it on.
>
> OR PICK A SONG
> Search 1,000 songs by title or artist. Each comes with knob settings, which pickup to use, what the original recording used that this amp can't do, and how confident the estimate is.
>
> NUDGE IT
> Too clean? Too dark? Tap Cleaner/Dirtier, Darker/Brighter or Drier/Wetter and the knobs move for you, staying within their range.
>
> SAVE YOUR TONES
> When you've found it, tap "I ended up at…", name the tone and record your knob positions. Your tones and favorite songs live under Saved. Export them as a spreadsheet any time.
>
> MADE FOR YOUR GUITAR
> Tell the app whether you play single-coils, humbuckers or P-90s and it adjusts the settings to suit.
>
> PRIVATE AND OFFLINE
> No account, no ads, no tracking. Everything works without a connection and your tones never leave your phone unless you export them.
>
> All settings are starting points: trust your ears. Song settings are estimates, not artist or factory settings.
>
> MiniACTone is an independent app and is not affiliated with or endorsed by Vox or Korg. Vox and AC Mini are trademarks of their respective owners.

Limit 4,000 [about 1,400].

## Keywords

```
guitar,amp,tone,settings,presets,songs,gain,reverb,boost,overdrive,clean,crunch,blues,rock,surf
```

Limit 100 [95]. No spaces after commas (they count). Leaves out the app name and category words, which Apple indexes already, and trademarks.

## What's new in this version

> First release.

## Categories and rating

- Primary category: Music. Secondary: Utilities.
- Age rating: 4+ (answer "None" to every content question).
- Price: Free, with no In-App Purchases.

## App privacy

- Data collection: **Data Not Collected.** No analytics, no network calls, no accounts. Saved tones stay in on-device storage; CSV export goes only where the user shares it.
- Privacy policy URL: https://thisbrain.ai/miniactone/privacy.html (source: `web/privacy.html`). Required even for "Data Not Collected". If a version starts using the network, update the page before that version ships.

## URLs

- Support URL (required): https://thisbrain.ai/miniactone/support.html (source: `web/support.html`).
- Marketing URL (optional): leave empty for now, or use the support page.

The pages work the same way as WineNoob's: the source lives in this repo's `web/` folder, and that folder is uploaded as-is to `thisbrain.ai/miniactone/` on the company site. The home page card, nav links and sitemap entries are in the company site's own repo. Settings in the app links to both pages (App Review guideline 5.1.1(i) wants the policy reachable inside the app too) and shows the version and build.

## Screenshots

Required: one iPhone set at 6.9" (1320 × 2868) or 6.5" (1284 × 2778); Apple scales it down for smaller phones.

The set is in `docs/app-store-screenshots/`: 1320 × 2868 PNGs with no alpha channel, taken on the iPhone 18 Pro Max simulator with the status bar at 9:41, in light mode, from build 5. Upload them in file order. They have no caption overlays; add those in a design tool if wanted.

Order, with a short caption for each if you add overlays:

1. `1-sounds.png`: Edge of breakup picked. "Pick a sound. See every knob."
2. `2-song.png`: Apache, starred. "1,000 songs, ready to dial in."
3. `3-nudge.png`: Classic rock crunch after Dirtier ×2 and Brighter. "Too clean? Nudge it."
4. `4-ended-up.png`: the form, named "Friday night rhythm", volume recorded. "Save the tone you ended up with."
5. `5-my-tones.png`: four named tones. "All your tones in one place."
6. `6-settings.png`: the pickup menu open. "Tuned for your pickups."

## Notes for App Review

App Review asked for more on the first submission; the full answers, which also go in the Notes field, are in [app-review-notes.md](app-review-notes.md). The short note below is the original.

> MiniACTone needs no account and no network connection. Pick a sound on the Sounds tab or a song on the Songs tab to see knob settings for the Vox AC Mini amplifier; "I ended up at…" saves a named tone under the Saved tab. The app is not affiliated with Vox or Korg; their names are used only to say which amp the settings are for.

### Private Cloud Compute entitlement

The App ID and distribution profile include the Private Cloud Compute capability, but the 1.0 app does not use it: the app has no entitlements file, so the signed binary does not claim it (build 5 signs with only `beta-reports-active` and `get-task-allow`). App Review checks the binary, so 1.0 needs no note about it.

When a version adds AI song-to-tone suggestions and the app starts claiming the entitlement, add this to that version's notes:

> This version uses Apple Intelligence, including Private Cloud Compute, to suggest amp settings for songs that are not in the app's built-in library. Only the song title and artist are sent; no personal data or saved tones are included. The feature is optional, and the app works fully offline without it.

Adjust the note to match what the feature actually sends, and update App Privacy if anything beyond the song name leaves the device.

## Copyright

`2026 <legal entity name>`: fill in the seller name from App Store Connect.
