import SwiftUI

/// First-launch tips dialog. Ported from `IntroDialog`/`IntroTip` in MainActivity.kt.
struct IntroSheet: View {
    let onDismiss: () -> Void
    @Environment(\.appColors) private var colors

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Welcome to \(appName)")
                .font(.title2.bold())

            VStack(alignment: .leading, spacing: 12) {
                IntroTipRow(systemImage: "pencil", text: "Tap any unit box and type a number — all other units update instantly.")
                IntroTipRow(systemImage: "doc.on.doc", text: "The copy icon on each card puts that value on your clipboard.")
                IntroTipRow(systemImage: "questionmark.circle", text: "Tap any unit to see its full name.")
                IntroTipRow(systemImage: "gearshape", text: "Open Settings to choose a theme or reorder and show/hide units.")
            }

            Button("Got it") { onDismiss() }
                .buttonStyle(.borderedProminent)
                .tint(colors.primary)
                .frame(maxWidth: .infinity)
        }
        .padding(24)
    }
}

private struct IntroTipRow: View {
    let systemImage: String
    let text: String
    @Environment(\.appColors) private var colors

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: systemImage)
                .foregroundStyle(colors.primary)
                .frame(width: 20)
                .padding(.top, 2)
            Text(text).font(.subheadline)
        }
    }
}
