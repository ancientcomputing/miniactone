# AC Mini Tone Finder

iPhone app (iOS 26+) with knob settings for the Vox AC Mini.

- `MiniACTone.xcodeproj`: the app. Open in Xcode and run.
- `Packages/ToneKit`: `AmpMapper` (settings model, calibration, mapper) and `ToneLibrary` (song search). Test with `swift test`.
- `tools/build_library.py`: regenerates `MiniACTone/library.json` from the settings CSV in `docs/`.

All song settings are unverified estimates from ChatGPT; the vibe presets other than Pure clean
and the calibration values are starting points to be tuned on the real amp.
