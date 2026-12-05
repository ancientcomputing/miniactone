import AmpMapper
import SwiftData
import SwiftUI

/// What the entry form starts from.
struct ResultDraft: Identifiable {
    let id = UUID()
    var settings: AmpSettings
    var volume: Double?
    var rating = 0
}

struct EndedUpView: View {
    let subject: ResultSubject
    @State var draft: ResultDraft
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @AppStorage("guitarType") private var guitar = GuitarType.asSuggested
    @State private var saveError: String?

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Pinned, so the panel stays in view while the knobs are edited.
                AmpPanel(settings: draft.settings, volume: draft.volume).padding([.horizontal, .bottom])
                Form {
                    Section("Knobs") {
                        knob("Gain", $draft.settings.gain)
                        knob("Tone", $draft.settings.tone)
                        knob("Reverb", $draft.settings.reverb)
                        Toggle("Record volume", isOn: Binding(
                            get: { draft.volume != nil },
                            set: { draft.volume = $0 ? 2 : nil }))
                        if draft.volume != nil {
                            knob("Volume", Binding(get: { draft.volume ?? 2 }, set: { draft.volume = $0 }))
                        }
                    }
                    Section("Switches") {
                        Picker("Mode", selection: $draft.settings.mode) {
                            Text("Clean").tag(AmpMode.clean)
                            Text("Drive").tag(AmpMode.drive)
                        }
                        Toggle("Boost", isOn: $draft.settings.boost)
                    }
                    Section("Was the suggestion any good?") {
                        Picker("Rating", selection: $draft.rating) {
                            Label("Thumbs down", systemImage: "hand.thumbsdown").labelStyle(.iconOnly).tag(-1)
                            Text("No rating").tag(0)
                            Label("Thumbs up", systemImage: "hand.thumbsup").labelStyle(.iconOnly).tag(1)
                        }
                        .pickerStyle(.segmented)
                    }
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("I ended up at…")
            .navigationBarTitleDisplayMode(.inline)
            .alert("Couldn't save", isPresented: Binding(get: { saveError != nil }, set: { if !$0 { saveError = nil } })) {
            } message: {
                Text(saveError ?? "")
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) { Button("Save", action: save) }
            }
        }
    }

    private func knob(_ name: String, _ value: Binding<Double>) -> some View {
        Stepper(value: value, in: Clock.range, step: 0.5) {
            LabeledContent(name) { Text(Clock.label(value.wrappedValue)).monospacedDigit() }
        }
    }

    private func save() {
        let result = UserResult(songID: subject.songID, vibeID: subject.vibeID, guitar: guitar,
                                suggested: subject.suggested.adjusted(for: guitar),
                                final: draft.settings, volume: draft.volume, rating: draft.rating)
        context.insert(result)
        do {
            // Write now: autosave can be lost if the app is closed right away.
            try context.save()
            dismiss()
        } catch {
            context.delete(result)
            saveError = error.localizedDescription
        }
    }
}
