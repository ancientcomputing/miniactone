import AmpMapper
import SwiftUI

struct SoundsView: View {
    @AppStorage("vibe") private var vibeID = Vibe.all[0].id

    private var vibe: Vibe { Vibe.all.first { $0.id == vibeID } ?? Vibe.all[0] }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                        ForEach(Vibe.all) { option in
                            Button { vibeID = option.id } label: {
                                Label(option.name, systemImage: option.id == vibe.id ? "largecircle.fill.circle" : "circle")
                                    .font(.subheadline)
                                    .multilineTextAlignment(.leading)
                                    .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                                    .padding(.horizontal, 10)
                                    .background(.quaternary.opacity(option.id == vibe.id ? 1 : 0.4),
                                                in: RoundedRectangle(cornerRadius: 10))
                            }
                            .buttonStyle(.plain)
                            .accessibilityAddTraits(option.id == vibe.id ? .isSelected : [])
                        }
                    }
                    MySettingsPanel(subject: .vibe(vibe)).id(vibe.id)
                    Text(vibe.summary).font(.headline)
                    Text("Try playing: \(vibe.tryPlaying.joined(separator: ", "))")
                    Text("Suggested starting settings for experimentation, not factory presets.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                .padding()
            }
            .navigationTitle("Select your sound")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
