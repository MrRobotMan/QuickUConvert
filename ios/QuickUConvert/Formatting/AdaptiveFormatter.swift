import UIKit
import BigDecimal

/// Decides, for a given rendered value and the width available to display
/// it in, whether to show it as a plain grouped number or fall back to
/// scientific notation so it never overflows its card. Ported from
/// `AdaptiveOutputTransformation` in Conversions.kt, using UIKit text
/// measurement in place of Compose's `TextMeasurer`.
struct AdaptiveFormatter {
    let font: UIFont
    let padding: CGFloat = 10

    private func width(of text: String) -> CGFloat {
        guard !text.isEmpty else { return 0 }
        return (text as NSString).size(withAttributes: [.font: font]).width
    }

    /// `rawText` is the plain (ungrouped) text as typed/displayed, used only
    /// to measure the leading-zero run for magnitudes under 1.
    func format(value: BigDecimal, rawText: String, availableWidth: CGFloat) -> String {
        let negativeOne: BigDecimal = -1
        let magnitude = value < 0 ? value * negativeOne : value

        let formattedWidth: CGFloat
        if magnitude >= 1 {
            let integerPart = String(value.trim.asString(.plain).split(separator: NumberInput.decimalSeparator, maxSplits: 1)[0])
            formattedWidth = width(of: NumberInput.insertingGroupSeparators(into: integerPart))
        } else {
            var firstSignificant = rawText.startIndex
            while firstSignificant < rawText.endIndex, !"123456789".contains(rawText[firstSignificant]) {
                firstSignificant = rawText.index(after: firstSignificant)
            }
            formattedWidth = width(of: String(rawText[rawText.startIndex..<firstSignificant]))
        }

        if formattedWidth <= availableWidth - padding {
            return NumberInput.insertingGroupSeparators(into: value.trim.asString(.plain))
        }
        return NumberInput.scientificNotation(value)
    }
}
