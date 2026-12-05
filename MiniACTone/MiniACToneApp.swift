import AmpMapper
import SwiftData
import SwiftUI
import ToneLibrary

@main
struct MiniACToneApp: App {
    private let library: SongLibrary = {
        guard let url = Bundle.main.url(forResource: "library", withExtension: "json"),
              let library = try? SongLibrary(contentsOf: url)
        else { fatalError("library.json is missing or unreadable") }
        return library
    }()

    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Sounds", systemImage: "dial.medium") { SoundsView() }
                Tab("Songs", systemImage: "music.note.list") { SongsView(library: library) }
                Tab("Favorites", systemImage: "star") { FavoritesView(library: library) }
                Tab("Settings", systemImage: "gearshape") { SettingsView(library: library) }
            }
            .modelContainer(for: UserResult.self)
        }
    }
}
