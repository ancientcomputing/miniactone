import AmpMapper
import SwiftData
import SwiftUI
import ToneLibrary
import UniformTypeIdentifiers

struct SettingsView: View {
    let library: SongLibrary
    @Query(sort: \UserResult.date) private var results: [UserResult]
    @AppStorage("guitarType") private var guitar = GuitarType.asSuggested

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Guitar pickups", selection: $guitar) {
                        ForEach(GuitarType.allCases, id: \.self) { Text(name($0)).tag($0) }
                    }
                } footer: {
                    Text("Humbuckers turn Tone up an hour. Single-coils turn it down half an hour.")
                }
                Section {
                    LabeledContent("Saved entries", value: "\(results.count)")
                    ShareLink("Export as CSV", item: ResultsFile(text: csv),
                              preview: SharePreview("AC Mini results"))
                        .disabled(results.isEmpty)
                } header: {
                    Text("My results")
                } footer: {
                    Text("Your \"I ended up at…\" entries stay on this device unless you export them.")
                }
                Section("About") {
                    Text("Knob settings for the Vox AC Mini. All settings are starting points; trust your ears.")
                    Text("Not affiliated with or endorsed by Vox or Korg.")
                }
            }
            .navigationTitle("Settings")
        }
    }

    private var csv: String {
        let songs = Dictionary(uniqueKeysWithValues: library.songs.map { ($0.id, $0) })
        return ResultExport.csv(results.compactMap { $0.record(songs: songs) })
    }

    private func name(_ type: GuitarType) -> String {
        switch type {
        case .asSuggested: "No adjustment"
        case .singleCoil: "Single-coil"
        case .humbucker: "Humbucker"
        case .p90: "P-90"
        }
    }
}

private struct ResultsFile: Transferable {
    let text: String

    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(exportedContentType: .commaSeparatedText) { Data($0.text.utf8) }
            .suggestedFileName("AC Mini results.csv")
    }
}
