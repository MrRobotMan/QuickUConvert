import Foundation
import BigDecimal

/// User input parsing/validation and adaptive display formatting for the
/// editable unit value fields. Ported from Conversions.kt.
enum NumberInput {
    static let decimalSeparator: Character = Character(Locale.current.decimalSeparator ?? ".")
    static let groupingSeparator: Character = Character(Locale.current.groupingSeparator ?? ",")

    // On paste, illegal characters may be present that are useful in plain
    // text for legibility (e.g. "1 234.456 789"). Strip them before validating.
    private static let removable: NSRegularExpression = {
        let escapedGroup = NSRegularExpression.escapedPattern(for: String(groupingSeparator))
        return try! NSRegularExpression(pattern: "\(escapedGroup)|\\s|_")
    }()

    // ^-?                                             optional leading '-'
    // (\d*{decimalSeparator}?\d*)                     digits, optional separator, digits
    // ([Ee][-+]?\d*)?                                 optional exponent
    // $
    // All digits are optional, so characters can be entered that later fail
    // to parse as a BigDecimal — that's handled by `parse` returning nil.
    private static let validInput: NSRegularExpression = {
        let escapedDecimal = NSRegularExpression.escapedPattern(for: String(decimalSeparator))
        return try! NSRegularExpression(pattern: "^-?\\d*\(escapedDecimal)?\\d*([Ee][-+]?\\d*)?$")
    }()

    /// Parses locale-formatted user input into a BigDecimal, or nil if unparsable.
    static func parse(_ text: String) -> BigDecimal? {
        let normalized = text.replacingOccurrences(of: String(decimalSeparator), with: ".")
        let value = BigDecimal(normalized)
        return value.isNaN ? nil : value
    }

    /// Whether `text` matches the shape of a (possibly incomplete) number.
    static func isValidInProgress(_ text: String) -> Bool {
        let range = NSRange(text.startIndex..., in: text)
        return validInput.firstMatch(in: text, range: range) != nil
    }

    /// Strips grouping separators/whitespace/underscores, for recovering a
    /// pasted value before validating it.
    static func sanitizePasted(_ text: String) -> String {
        let range = NSRange(text.startIndex..., in: text)
        return removable.stringByReplacingMatches(in: text, range: range, withTemplate: "")
    }

    /// Converts `value` from `from` to `to`'s unit, formatted for display
    /// ("Invalid" if the units are mismatched). Ported from `convertedOrInvalid`.
    static func convertedOrInvalid(_ value: BigDecimal, from: UnitDefinition, to: UnitDefinition) -> String {
        guard let result = try? from.convertTo(value, to: to) else { return "Invalid" }
        return result.trim.asString(.plain)
    }

    /// Inserts grouping separators into a plain decimal/scientific string,
    /// e.g. "1234567.89" -> "1,234,567.89". Ported from `formatWithSeparators`
    /// / `insertGroupSeparators`.
    static func insertingGroupSeparators(into text: String) -> String {
        guard !text.isEmpty else { return text }
        var chars = Array(text)
        let end = chars.count
        let signOffset = chars.first == "-" ? 1 : 0
        let decimalIndex = chars.firstIndex(of: decimalSeparator) ?? end
        let exponentIndex = chars.firstIndex(where: { $0 == "E" || $0 == "e" }) ?? end
        var index = min(decimalIndex, exponentIndex) - 3
        while index > signOffset {
            chars.insert(groupingSeparator, at: index)
            index -= 3
        }
        return String(chars)
    }

    /// The scientific-notation form Compose's `NumberFormat`/`DecimalFormat`
    /// pattern "0.####E0" would produce: up to 4 significant fractional
    /// digits, trailing zeros trimmed, exponent with no leading '+'/zero-pad.
    static func scientificNotation(_ value: BigDecimal) -> String {
        let formatter = NumberFormatter()
        formatter.locale = Locale.current
        formatter.numberStyle = .scientific
        formatter.positiveFormat = "0.####E0"
        formatter.negativeFormat = "-0.####E0"
        formatter.exponentSymbol = "E"
        let decimal = Decimal(string: value.trim.asString(.plain), locale: Locale(identifier: "en_US")) ?? 0
        return formatter.string(from: decimal as NSDecimalNumber) ?? value.asString(.scientific)
    }
}
