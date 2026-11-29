import SwiftUI

/// Responsive grid of unit cards. Ported from `ConvertItem` in
/// MainActivity.kt — uses `LazyVGrid`'s adaptive columns instead of
/// manually computing a column count from measured width (see the plan's
/// simplification notes).
struct ConvertGridView: View {
    let units: [UnitDefinition]
    @ObservedObject var viewModel: ConverterViewModel

    private let columns = [GridItem(.adaptive(minimum: 150), spacing: 10)]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(units) { unit in
                    UnitCardView(
                        unit: unit,
                        plainValue: viewModel.values[unit.symbol] ?? "",
                        onCommit: { text in viewModel.commitEdit(symbol: unit.symbol, rawText: text) }
                    )
                }
            }
        }
        .scrollDismissesKeyboard(.interactively)
    }
}
