import SwiftUI

struct ContentView: View {
    @State private var key = MusicKey.majors.first { $0.name == "C" }!
    @State private var pitch = 0

    private var newKey: MusicKey {
        let newPitch = ((key.pitch + pitch) % 12 + 12) % 12
        return MusicKey.chromatic(minor: key.isMinor)[newPitch]
    }

    private func title(_ k: MusicKey) -> String {
        k.isMinor ? "\(String(k.name.dropLast()))m" : "\(k.name)"
    }

    private func label(_ n: Int) -> String { n > 0 ? "+\(n)" : "\(n)" }

    var body: some View {
        VStack(spacing: 10) {
            row("Key", icon: "music.note") {
                Picker("Key", selection: $key) {
                    ForEach(MusicKey.majors) { Text(title($0)).tag($0) }
                    Divider()
                    ForEach(MusicKey.minors) { Text(title($0)).tag($0) }
                }
            }
            Divider()
            row("Pitch", icon: "plus.forwardslash.minus") {
                NumberInput(title: "Pitch", value: $pitch, range: -12...12, step: 1)
            }
            Divider()
            row("New Key", icon: "arrow.right") {
                Text(title(newKey).display)
                    .font(.title.weight(.semibold))
            }
        }
        .padding(15)
        .frame(width: 200)
        .fontDesign(.monospaced)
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
                .fixedSize()
        }
    }
}
