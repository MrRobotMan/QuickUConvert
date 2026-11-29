import SwiftUI

/// Primary color setting: a preview swatch, a native `ColorPicker` for a
/// custom color, and a grid of preset swatches. Ported from
/// `PrimaryColorSetting` in ColorPicker.kt — uses SwiftUI's built-in
/// `ColorPicker` instead of hand-rolled RGB sliders (see the plan's
/// simplification notes); the preset swatch grid itself is a direct port.
struct PrimaryColorPickerView: View {
    let color: Color
    let onColorChange: (Color) -> Void

    @Environment(\.appColors) private var colors
    private var isCustom: Bool { !presetPrimaryColors.contains { $0.argb == color.argb } }

    private let swatchColumns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 8)

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Primary color").font(.body)
            Text("Headers, selected items and toggles")
                .font(.caption)
                .foregroundStyle(colors.onSurfaceVariant)

            HStack(spacing: 12) {
                swatch(color, selected: true, size: 36)

                ColorPicker("Custom", selection: Binding(
                    get: { color },
                    set: { onColorChange($0) }
                ), supportsOpacity: false)
                .labelsHidden()

                Text(isCustom ? color.hexString : "Preset")
                    .font(.caption.monospaced())
                    .foregroundStyle(colors.onSurfaceVariant)

                Spacer()
            }

            LazyVGrid(columns: swatchColumns, spacing: 8) {
                ForEach(Array(presetPrimaryColors.enumerated()), id: \.offset) { _, preset in
                    swatch(preset, selected: preset.argb == color.argb, size: 28)
                        .onTapGesture { onColorChange(preset) }
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    private func swatch(_ swatchColor: Color, selected: Bool, size: CGFloat) -> some View {
        RoundedRectangle(cornerRadius: boxyCornerRadius)
            .fill(swatchColor)
            .frame(width: size, height: size)
            .overlay(
                RoundedRectangle(cornerRadius: boxyCornerRadius)
                    .strokeBorder(selected ? colors.onSurface : .clear, lineWidth: 2)
            )
    }
}
