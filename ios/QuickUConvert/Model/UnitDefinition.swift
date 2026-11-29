import BigDecimal

/// A unit of measure within a `Category`, able to convert a value to and
/// from the category's SI base unit. Ported from Units.kt.
///
/// `symbol` is assumed unique across the whole app (mirrors the Kotlin
/// side's own assumption, noted in Settings.kt, that unit symbols never
/// clash) — it's used as a stable identity key for settings persistence
/// and SwiftUI list identity.
class UnitDefinition: Identifiable, Hashable {
    /// Symbol used in equations, e.g. "m".
    let symbol: String
    /// Full name, for tooltip display, e.g. "Meters".
    let name: String
    let category: Category
    /// 1 UNIT = standardize(1) BASE UNITS.
    let standardize: (BigDecimal) -> BigDecimal

    init(_ symbol: String, _ name: String, _ category: Category, _ standardize: @escaping (BigDecimal) -> BigDecimal) {
        self.symbol = symbol
        self.name = name
        self.category = category
        self.standardize = standardize
    }

    var id: String { symbol }

    static func == (lhs: UnitDefinition, rhs: UnitDefinition) -> Bool { lhs.symbol == rhs.symbol }
    func hash(into hasher: inout Hasher) { hasher.combine(symbol) }

    /// Converts `inputValue` (in `self`'s unit) to `other`'s unit.
    func convertTo(_ inputValue: BigDecimal, to other: UnitDefinition) throws -> BigDecimal {
        guard category == other.category else {
            throw IllegalConversionError(
                message: "Can't convert from \(symbol) to \(other.symbol). Base units are mismatched \(category.baseUnitSymbol) and \(other.category.baseUnitSymbol)"
            )
        }
        // 0 of any unit in a linear (non-temperature) category converts to
        // 0 of any other — guarded explicitly because the inversion below
        // would otherwise divide by zero.
        if inputValue == 0 { return 0 }
        let one: BigDecimal = 1
        let thisStandard = standardize(inputValue)
        let base = one.dividing(by: thisStandard)
        let otherStandard = other.standardize(base)
        return one.dividing(by: otherStandard)
    }
}

/// Temperature conversions are affine (e.g. °C = K - 273.15), not purely
/// multiplicative, so they can't use the generic 1/x inversion above.
/// Ported from the `TemperatureUnits` subclass in DerivedUnits.kt.
final class TemperatureUnit: UnitDefinition {
    let fromStandard: (BigDecimal) -> BigDecimal

    init(_ symbol: String, _ name: String, _ standardize: @escaping (BigDecimal) -> BigDecimal, _ fromStandard: @escaping (BigDecimal) -> BigDecimal) {
        self.fromStandard = fromStandard
        super.init(symbol, name, .temperature, standardize)
    }

    override func convertTo(_ inputValue: BigDecimal, to other: UnitDefinition) throws -> BigDecimal {
        guard let other = other as? TemperatureUnit else {
            throw IllegalConversionError(
                message: "Can't convert from \(symbol) to \(other.symbol). Base units are mismatched \(category.baseUnitSymbol) and \(other.category.baseUnitSymbol)"
            )
        }
        return other.fromStandard(standardize(inputValue))
    }
}
