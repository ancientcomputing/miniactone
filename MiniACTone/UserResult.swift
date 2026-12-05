import AmpMapper
import Foundation
import SwiftData
import ToneLibrary

/// What the player actually settled on for a song or preset sound. Stays on the device unless exported.
@Model
final class UserResult {
    var date: Date
    var songID: Int
    /// Set instead of a song id for preset sounds.
    var vibeID: String?
    var guitarRaw: String
    // What the app was suggesting at the time, so later library changes don't rewrite history.
    var suggested: AmpSettings
    var final: AmpSettings
    var volume: Double?
    /// 1 thumbs up, -1 thumbs down, 0 not rated.
    var rating: Int

    init(songID: Int, vibeID: String?, guitar: GuitarType, suggested: AmpSettings, final: AmpSettings, volume: Double?, rating: Int) {
        date = .now
        self.songID = songID
        self.vibeID = vibeID
        guitarRaw = guitar.rawValue
        self.suggested = suggested
        self.final = final
        self.volume = volume
        self.rating = rating
    }

    /// nil if the song or sound no longer exists.
    func record(songs: [Int: Song]) -> ResultRecord? {
        let title: String, artist: String, toneTarget: String
        if let vibeID {
            guard let vibe = Vibe.all.first(where: { $0.id == vibeID }) else { return nil }
            (title, artist, toneTarget) = (vibe.name, "", "Preset sound")
        } else {
            guard let song = songs[songID] else { return nil }
            (title, artist, toneTarget) = (song.title, song.artist, song.toneTarget)
        }
        return ResultRecord(date: date, songID: vibeID == nil ? songID : nil, title: title, artist: artist, toneTarget: toneTarget,
                     guitar: GuitarType(rawValue: guitarRaw) ?? .asSuggested,
                     suggested: suggested, final: final, volume: volume, rating: rating)
    }
}
