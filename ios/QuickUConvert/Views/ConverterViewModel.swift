import Foundation
import BigDecimal

/// Owns the current category's values and the conversion logic for the
/// main screen. Ported from the state/logic in `Convert()`/`ConvertItem()`
/// in MainActivity.kt and `resetValues`/`updateValues` in Conversions.kt.
///
/// Unlike the Kotlin side (a fixed-size positional `TextFieldState` array,
/// a workaround for Compose's lack of dynamically-sized remembered state),
/// this keeps a `[symbol: plainValueString]` dictionary — see the plan's
/// simplification notes. Values here are always the plain (ungrouped)
/// decimal string or "Invalid"; adaptive display formatting (grouping /
/// scientific notation) is applied by the view at render time, where the
/// available width is actually known.
@MainActor
final class ConverterViewModel: ObservableObject {
    @Published private(set) var category: Category
    @Published private(set) var values: [String: String] = [:]
    @Published var errorMessage: String?

    private let settings: SettingsStore

    init(settings: SettingsStore) {
        self.settings = settings
        category = settings.lastCategory
        reset()
    }

    var visibleUnits: [UnitDefinition] { settings.visibleUnits(for: category) }

    func changeCategory(to newCategory: Category) {
        guard newCategory != category else { return }
        category = newCategory
        settings.lastCategory = newCategory
        reset()
    }

    /// Re-derives every field from "1" of the first visible unit. Called on
    /// launch and whenever the category (or its visible/ordered units) changes.
    func reset() {
        let units = visibleUnits
        guard let first = units.first else {
            values = [:]
            return
        }
        var newValues: [String: String] = [first.symbol: "1"]
        for unit in units.dropFirst() {
            newValues[unit.symbol] = NumberInput.convertedOrInvalid(1, from: first, to: unit)
        }
        values = newValues
    }

    /// Applies a user-entered value for `symbol`, recomputing every other
    /// visible field. Returns false (and sets `errorMessage`) if the text
    /// was rejected, in which case the view should revert its field.
    @discardableResult
    func commitEdit(symbol: String, rawText: String) -> Bool {
        guard let parsed = NumberInput.parse(rawText) else {
            errorMessage = "Unparsable value, reverting"
            return false
        }
        let units = visibleUnits
        guard let unit = units.first(where: { $0.symbol == symbol }) else { return false }
        if unit.category == .temperature, unit.standardize(parsed) < BigDecimal(0) {
            errorMessage = "Andrew, temperatures can't go below absolute zero without breaking the universe!"
            return false
        }
        var newValues = values
        for other in units where other.symbol != symbol {
            newValues[other.symbol] = NumberInput.convertedOrInvalid(parsed, from: unit, to: other)
        }
        newValues[symbol] = rawText
        values = newValues
        return true
    }
}
