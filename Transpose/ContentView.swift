import SwiftUI

struct ContentView: View {
    @State private var key = MusicKey.majors.first { $0.name == "C" }!
    @State private var keyMode: KeyMode = .major
    @State private var pitch = 0

    private var newKey: MusicKey {
        let newPitch = ((key.pitch + pitch) % 12 + 12) % 12
        return MusicKey.chromatic(minor: keyMode == .minor)[newPitch]
    }

    private func title(_ k: MusicKey) -> String {
        k.isMinor ? "\(String(k.name.dropLast()))m" : k.name
    }

    private func label(_ n: Int) -> String { n > 0 ? "+\(n)" : "\(n)" }

    var body: some View {
        VStack(spacing: 10) {
            Picker("Mode", selection: $keyMode) {
                ForEach(KeyMode.allCases) { item in
                    Text(item.rawValue).tag(item)
                }
            }
            .labelsHidden()
            .pickerStyle(.segmented)
            Divider()
            row("Key", icon: "music.note") {
                Picker("Key", selection: $key) {
                    if keyMode == .major {
                        ForEach(MusicKey.majors) { Text(title($0)).tag($0) }
                    } else {
                        ForEach(MusicKey.minors) { Text(title($0)).tag($0) }
                    }
                }
            }
            Divider()
            row("Pitch", icon: "plus.forwardslash.minus") {
                NumberInput(title: "Pitch", value: $pitch, range: -12...12, step: 1)
            }
            Divider()
            row("New Key", icon: "arrow.right") {
                Text(title(newKey))
                    .font(.title.weight(.semibold))
            }
        }
        .padding(15)
        .frame(width: 200)
        .fontDesign(.monospaced)
        .onChange(of: keyMode) { _, newMode in
            let targetPitch = key.pitch
            if newMode == .major {
                key = MusicKey.majors.first { $0.pitch == targetPitch } ?? MusicKey.majors[0]
            } else {
                key = MusicKey.minors.first { $0.pitch == targetPitch } ?? MusicKey.minors[0]
            }
        }
    }

    private func row<Content: View>(
        _ name: String, icon: String, @ViewBuilder content: () -> Content
    ) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .frame(width: 24, height: 24)
                .background(.fill, in: .rect(cornerRadius: 6))
            Text(name)
                .textCase(.uppercase)
            Spacer()
            content()
                .labelsHidden()
                .pickerStyle(.menu)
        }
        .frame(maxWidth: .infinity)
    }
}
