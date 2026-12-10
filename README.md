# MiniACTone

iPhone app (iOS 26+) with knob settings for the Vox AC Mini. Shows on the home screen as MiniACTone.

<a href="https://apps.apple.com/app/mini-ac-tone/id6843457561"><img src="https://tools.applemediaservices.com/api/badges/download-on-the-app-store/black/en-us?size=250x83" alt="Download on the App Store" width="200" height="67"></a>

Get it on the [App Store](https://apps.apple.com/app/mini-ac-tone/id6843457561). [Support](https://thisbrain.ai/miniactone/support.html) · [Privacy](https://thisbrain.ai/miniactone/privacy.html) · Apache License 2.0. Not affiliated with or endorsed by Vox or Korg.

<p>
  <img src="docs/screenshots/sounds.png" alt="Sounds: pick a preset sound and see the amp panel with nudge buttons" width="300">
  <img src="docs/screenshots/saved.png" alt="Saved: My tones list with the bottom bar for back, My tones and Favorites" width="300">
</p>

- `MiniACTone.xcodeproj`: the app. Open in Xcode and run.
- `Packages/ToneKit`: `AmpMapper` (settings model, calibration, mapper) and `ToneLibrary` (song search). Test with `swift test`.
- `tools/build_library.py`: regenerates `MiniACTone/library.json` from the settings CSV in `docs/`.

All song settings are unverified estimates from ChatGPT; the preset sounds
and the calibration values are starting points to be tuned on the real amp.
