#!/usr/bin/env python3
"""Converts the AC Mini settings CSV into the app's bundled library.json."""
import csv, json, pathlib, sys

root = pathlib.Path(__file__).resolve().parent.parent
source = root / "docs/AC30 Heritage Seed List 1000 Songs - AC Mini settings.csv"
target = root / "MiniACTone/library.json"


def knob(text):
    hour, minute = map(int, text.split(":"))
    value = (hour - 7) % 12 + minute / 60
    if not 0 <= value <= 10:
        sys.exit(f"knob position out of range: {text}")
    return value


songs = []
with source.open(encoding="utf-8-sig", newline="") as f:
    for row in csv.DictReader(f):
        # The CSV appends two generic sentences to every note; keep only the playing tip.
        tip = row["AC Mini notes"].split(" For “")[0].strip()
        songs.append({
            "id": int(row["#"]),
            "title": row["Song"],
            "artist": row["Artist"],
            "decade": row["Decade"],
            "guitarist": row["Guitarist"],
            "ac30Link": row["AC30 link"],
            "sourceURL": row["Source"],
            "toneTarget": row["AC Mini tone target"],
            "pickupPosition": row["Pickup position"],
            "pickupType": row["Pickup type"],
            "pedal": row["External effect / pedal"],
            "confidence": row["Confidence"],
            "tip": tip,
            "settings": {
                "gain": knob(row["AC Mini gain"]),
                "tone": knob(row["AC Mini tone"]),
                "reverb": knob(row["AC Mini reverb"]),
                "boost": {"On": True, "Off": False}[row["AC Mini boost"]],
                "mode": {"Clean": "clean", "Drive": "drive"}[row["AC Mini channel"]],
            },
        })

target.write_text(json.dumps(songs, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
print(f"{len(songs)} songs -> {target.relative_to(root)}")
