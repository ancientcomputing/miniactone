import AmpMapper
import Foundation

/// One "I ended up at…" entry, flattened for export.
public struct ResultRecord: Sendable {
    public var date: Date
    /// nil for preset sounds.
    public var songID: Int?
    public var title, artist, toneTarget: String
    public var guitar: GuitarType
    public var suggested, final: AmpSettings
    public var volume: Double?
    /// 1 thumbs up, -1 thumbs down, 0 not rated.
    public var rating: Int

    public init(date: Date, songID: Int?, title: String, artist: String, toneTarget: String,
                guitar: GuitarType, suggested: AmpSettings, final: AmpSettings, volume: Double?, rating: Int) {
        self.date = date
        self.songID = songID
        self.title = title
        self.artist = artist
        self.toneTarget = toneTarget
        self.guitar = guitar
        self.suggested = suggested
        self.final = final
        self.volume = volume
        self.rating = rating
    }
}

public enum ResultExport {
    static let header = ["date", "song_id", "song", "artist", "tone_target", "guitar",
                         "suggested_gain", "suggested_tone", "suggested_reverb", "suggested_boost", "suggested_mode",
                         "final_gain", "final_tone", "final_reverb", "final_boost", "final_mode",
                         "final_volume", "rating"]

    public static func csv(_ records: [ResultRecord]) -> String {
        func knobs(_ s: AmpSettings) -> [String] {
            [Clock.label(s.gain), Clock.label(s.tone), Clock.label(s.reverb), s.boost ? "On" : "Off", s.mode.rawValue]
        }
        let rows = records.map { r in
            [r.date.ISO8601Format(), r.songID.map(String.init) ?? "", r.title, r.artist, r.toneTarget, r.guitar.rawValue]
                + knobs(r.suggested) + knobs(r.final)
                + [r.volume.map(Clock.label) ?? "", String(r.rating)]
        }
        return ([header] + rows).map { $0.map(escape).joined(separator: ",") }.joined(separator: "\r\n") + "\r\n"
    }

    static func escape(_ field: String) -> String {
        guard field.contains(where: { ",\"\r\n".contains($0) || $0 == "\r\n" }) else { return field }
        return "\"" + field.replacingOccurrences(of: "\"", with: "\"\"") + "\""
    }
}
