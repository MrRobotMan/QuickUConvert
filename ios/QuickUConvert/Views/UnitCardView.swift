import SwiftUI
import BigDecimal

/// One editable card: a value field, the unit symbol (tap for its full
/// name), and a copy button. Ported from `UnitCard` in MainActivity.kt.
struct UnitCardView: View {
    let unit: UnitDefinition
    let plainValue: String
    /// Returns false if the edit was rejected (the card should revert).
    let onCommit: (String) -> Bool

    @Environment(\.appColors) private var colors
    @FocusState private var isFocused: Bool
    @State private var editingText: String = ""
    @State private var savedText: String = ""
    @State private var copied = false
    @State private var showTooltip = false
    @State private var fieldWidth: CGFloat = 0

    private var displayText: String {
        guard !isFocused else { return editingText }
        let value = BigDecimal(plainValue)
        guard plainValue != "Invalid", !value.isNaN else { return plainValue }
        let formatter = AdaptiveFormatter(font: .preferredFont(forTextStyle: .title3))
        return formatter.format(value: value, rawText: plainValue, availableWidth: fieldWidth)
    }

    var body: some View {
        HStack(alignment: .center, spacing: 8) {
            TextField("", text: $editingText)
                .keyboardType(.numbersAndPunctuation)
                .font(.title3)
                .focused($isFocused)
                .background(
                    GeometryReader { geo in
                        Color.clear.onAppear { fieldWidth = geo.size.width }
                            .onChange(of: geo.size.width) { _, new in fieldWidth = new }
                    }
                )
                .onAppear { editingText = displayText }
                .onChange(of: isFocused) { _, focused in
                    if focused {
                        savedText = plainValue
                        editingText = ""
                    } else if editingText.isEmpty {
                        editingText = savedText
                    } else if !onCommit(editingText) {
                        editingText = savedText
                    }
                }
                .onChange(of: plainValue) { _, _ in
                    if !isFocused { editingText = displayText }
                }
                .onSubmit { isFocused = false }

            VStack(alignment: .trailing, spacing: 4) {
                Button {
                    showTooltip.toggle()
                } label: {
                    Text(unit.symbol)
                        .font(.footnote.bold())
                        .foregroundStyle(colors.primary)
                }
                .buttonStyle(.plain)
                .popover(isPresented: $showTooltip) {
                    Text(unit.name).font(.subheadline).padding(10)
                        .presentationCompactAdaptation(.popover)
                }

                Button {
                    UIPasteboard.general.string = plainValue
                    copied = true
                    Task {
                        try? await Task.sleep(for: .milliseconds(1500))
                        copied = false
                    }
                } label: {
                    Image(systemName: copied ? "checkmark" : "doc.on.doc")
                        .font(.system(size: 14))
                        .foregroundStyle(copied ? Color.green : colors.primary.opacity(0.7))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(colors.surfaceContainerHigh)
        .clipShape(RoundedRectangle(cornerRadius: boxyCornerRadius))
        .shadow(color: isFocused ? colors.primary.opacity(0.4) : .black.opacity(0.15), radius: isFocused ? 4 : 2, y: 1)
    }
}
