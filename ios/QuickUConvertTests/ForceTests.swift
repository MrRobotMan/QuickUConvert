import XCTest
import BigDecimal
@testable import QuickUConvert

final class ForceTests: XCTestCase {
    func testKilonewton() throws {
        let expected = BigDecimal("1000.0")
        let actual = try kilonewtonUnit.convertTo(1, to: newtonUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramForce() throws {
        let expected = earthGravity
        let actual = try kilogramForceUnit.convertTo(1, to: newtonUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testDyne() throws {
        let expected = BigDecimal("1E-5")
        let actual = try dyneUnit.convertTo(1, to: newtonUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPoundForce() throws {
        let expected = BigDecimal("4.44822")
        let actual = try poundForceUnit.convertTo(1, to: newtonUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 6)
    }

    func testKips() throws {
        let expected = BigDecimal("4448.22")
        let actual = try kipsUnit.convertTo(1, to: newtonUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 6)
    }

    func testPoundal() throws {
        let expected = BigDecimal("0.138254954376")
        let actual = try poundalUnit.convertTo(1, to: newtonUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
