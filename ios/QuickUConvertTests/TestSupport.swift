import XCTest
import BigDecimal
@testable import QuickUConvert

/// `BigDecimal.==` (Equatable) considers scale like Java's `equals`
/// (1.0 != 1.00), while the Kotlin tests this suite ports deliberately use
/// `compareTo(...) == 0` (numeric equality, scale-independent) throughout.
/// `<`/`>` on this library compare numeric value, so this mirrors that.
/// `UnitDefinition.convertTo`'s generic (non-temperature) conversion
/// round-trips the value through a reciprocal (1/x, then 1/that) to reach
/// the target unit. Whenever that reciprocal doesn't terminate, it's
/// rounded to `highPrecision` (100 significant digits) — and inverting a
/// rounded value doesn't exactly recover the original, even when the
/// original has far fewer significant digits (the error isn't pushed
/// arbitrarily far out; it surfaces within a handful of digits of the
/// rounding precision). So exact BigDecimal equality is the wrong check
/// for almost any of these tests, matching Kotlin's own originals, which
/// also compare via a ratio or an explicit (lower) `MathContext` rather
/// than raw equality, for the same reason. 50 significant digits is
/// comfortably below the 100-digit computation precision, so it still
/// catches a real formula/constant bug (which shows up in the first few
/// digits), while tolerating the inherent round-trip error.
func assertBigDecimalEqual(_ actual: BigDecimal, _ expected: BigDecimal, significantDigits: Int = 50, file: StaticString = #filePath, line: UInt = #line) {
    XCTAssertFalse(actual.isNaN || expected.isNaN, "NaN result", file: file, line: line)
    let rounding = Rounding(.toNearestOrEven, significantDigits)
    let roundedActual = actual.divide(BigDecimal(1), rounding)
    let roundedExpected = expected.divide(BigDecimal(1), rounding)
    XCTAssertTrue(!(roundedActual < roundedExpected) && !(roundedExpected < roundedActual), "\(actual) != \(expected)", file: file, line: line)
}
