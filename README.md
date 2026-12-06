# AC Mini Tone Finder

iPhone app (iOS 26+) with knob settings for the Vox AC Mini. Shows on the home screen as MiniACTone.

<p>
  <img src="docs/screenshots/sounds.png" alt="Sounds: pick a preset sound and see the amp panel with nudge buttons" width="300">
  <img src="docs/screenshots/saved.png" alt="Saved: My tones list with the bottom bar for back, My tones and Favorites" width="300">
</p>

- `MiniACTone.xcodeproj`: the app. Open in Xcode and run.
- `Packages/ToneKit`: `AmpMapper` (settings model, calibration, mapper) and `ToneLibrary` (song search). Test with `swift test`.
- `tools/build_library.py`: regenerates `MiniACTone/library.json` from the settings CSV in `docs/`.

All song settings are unverified estimates from ChatGPT; the preset sounds
and the calibration values are starting points to be tuned on the real amp.
