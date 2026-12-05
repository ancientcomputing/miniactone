import Testing
@testable import AmpMapper

@Test func clockRoundTrips() {
    #expect(Clock.value("7:00") == 0)
    #expect(Clock.value("12:00") == 5)
    #expect(Clock.value("5:00") == 10)
    #expect(Clock.value("6:00") == nil)
    for step in 0...20 { #expect(Clock.value(Clock.label(Double(step) / 2)) == Double(step) / 2) }
}

@Test(arguments: [
    (DriveClass.clean, "8:00", "10:00", "1:00", "11:00", false),
    (.edgeOfBreakup, "11:00", "1:00", "12:00", "10:00", false),
    (.crunch, "1:00", "3:00", "12:00", "9:30", false),
    (.overdrive, "11:00", "2:00", "12:30", "9:30", true),
    (.highGain, "2:00", "4:30", "1:00", "9:00", true),
    (.fuzz, "4:00", "5:00", "11:00", "9:00", true),
])
func everyAnchor(drive: DriveClass, low: String, high: String, tone: String, reverb: String, boost: Bool) throws {
    let c = try Calibration.bundled()
    let soft = c.settings(for: ToneProfile(drive: drive, driveAmount: 0, brightness: 5, ambience: 5))
    let hard = c.settings(for: ToneProfile(drive: drive, driveAmount: 10, brightness: 5, ambience: 5))
    #expect(Clock.label(soft.gain) == low)
    #expect(Clock.label(hard.gain) == high)
    #expect(Clock.label(soft.tone) == tone)
    #expect(Clock.label(soft.reverb) == reverb)
    #expect(soft.boost == boost)
}

@Test(arguments: [(GuitarType.asSuggested, 0.0), (.singleCoil, -0.5), (.humbucker, 1.0), (.p90, 0.0)])
func guitarOffsets(guitar: GuitarType, offset: Double) throws {
    let c = try Calibration.bundled()
    let p = ToneProfile(drive: .crunch, driveAmount: 5, brightness: 5, ambience: 5)
    #expect(c.settings(for: p, guitar: guitar).tone == c.settings(for: p).tone + offset)
}

@Test func reverbIsCapped() throws {
    let c = try Calibration.bundled()
    for drive in DriveClass.allCases {
        let s = c.settings(for: ToneProfile(drive: drive, driveAmount: 99, brightness: 99, ambience: 99))
        #expect(s.reverb <= Calibration.reverbCap)
        #expect(Clock.range.contains(s.gain) && Clock.range.contains(s.tone))
    }
}

@Test func nudgesStayOnTheKnob() {
    for nudge in Nudge.allCases {
        var s = Vibe.all[0].settings
        for _ in 0..<40 {
            s = s.nudged(nudge)
            #expect([s.gain, s.tone, s.reverb].allSatisfy(Clock.range.contains))
        }
    }
}

@Test func pureCleanMatchesOriginalWidget() {
    let s = Vibe.all[0].settings
    #expect([s.gain, s.tone, s.reverb].map(Clock.label) == ["9:00", "1:00", "11:00"])
    #expect(!s.boost && s.mode == .clean)
}
