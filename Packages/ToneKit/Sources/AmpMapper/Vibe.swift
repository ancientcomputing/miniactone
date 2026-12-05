/// The "pick a sound" presets. Pure clean matches the original widget exactly;
/// the others are starting points still to be dialed in on the real amp.
public struct Vibe: Identifiable, Sendable {
    public let id: String
    public let name: String
    public let summary: String
    public let tryPlaying: [String]
    public let settings: AmpSettings

    init(_ id: String, _ name: String, _ summary: String, _ tryPlaying: [String],
         gain: String, tone: String, reverb: String, boost: Bool, mode: AmpMode) {
        self.id = id
        self.name = name
        self.summary = summary
        self.tryPlaying = tryPlaying
        settings = AmpSettings(gain: Clock.value(gain)!, tone: Clock.value(tone)!,
                               reverb: Clock.value(reverb)!, boost: boost, mode: mode)
    }

    public static let all: [Vibe] = [
        Vibe("clean", "Pure clean", "Maximum note separation, sparkle and dynamics.",
             ["Wipeout", "Sweet Home Alabama"],
             gain: "9:00", tone: "1:00", reverb: "11:00", boost: false, mode: .clean),
        Vibe("edge", "Edge of breakup", "Clean when you play softly, gritty when you dig in.",
             ["Under the Bridge", "Brown Sugar"],
             gain: "12:00", tone: "12:00", reverb: "10:00", boost: false, mode: .clean),
        Vibe("blues", "Blues overdrive", "Warm, touch-sensitive drive with singing mids.",
             ["Pride and Joy", "The Thrill Is Gone"],
             gain: "12:30", tone: "12:30", reverb: "9:30", boost: true, mode: .drive),
        Vibe("lead", "Sustained melodic lead", "Smooth sustain for solos and held bends.",
             ["Comfortably Numb", "Parisienne Walkways"],
             gain: "1:30", tone: "11:00", reverb: "11:30", boost: true, mode: .drive),
        Vibe("crunch", "Classic rock crunch", "Punchy British rhythm that keeps chords clear.",
             ["Back in Black", "All Right Now"],
             gain: "2:00", tone: "12:00", reverb: "9:30", boost: false, mode: .drive),
        Vibe("heavy", "Heavy crunch", "As heavy as this amp goes. Add a pedal for more.",
             ["Smoke on the Water", "Basket Case"],
             gain: "3:30", tone: "1:00", reverb: "9:00", boost: true, mode: .drive),
    ]
}
