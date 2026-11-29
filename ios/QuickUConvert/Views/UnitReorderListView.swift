import SwiftUI

/// Unit visibility & order list for the selected category. Ported from
/// `ReorderableUnitList` in SettingsScreen.kt — uses a native `List` with
/// `.onMove`/edit mode instead of a hand-built long-press-drag gesture
/// engine (see the plan's simplification notes); dragging the standard
/// reorder handles (shown while editing) replaces the long-press gesture,
/// and a toggle per row replaces the custom `BoxSwitch`.
struct UnitReorderListView: View {
    @Binding var unitPrefs: [UnitPref]
    let onToggle: (Int, Bool) -> Void
    let onReorder: (IndexSet, Int) -> Void

    var body: some View {
        List {
            ForEach(Array(unitPrefs.enumerated()), id: \.element.id) { index, pref in
                HStack {
                    Text("\(pref.name) (\(pref.symbol))")
                        .font(.body.weight(.medium))
                    Spacer()
                    Toggle("", isOn: Binding(
                        get: { pref.visible },
                        set: { onToggle(index, $0) }
                    ))
                    .labelsHidden()
                }
            }
            .onMove(perform: onReorder)
        }
        .listStyle(.plain)
        .frame(minHeight: CGFloat(unitPrefs.count) * 44 + 16)
        .scrollDisabled(true)
        .environment(\.editMode, .constant(.active))
    }
}
