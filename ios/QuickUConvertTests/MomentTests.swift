import XCTest
import BigDecimal
@testable import QuickUConvert

final class MomentTests: XCTestCase {
    func testKilonewtonMeter() throws {
        let expected: BigDecimal = 1000
        let actual = try kilonewtonMeterUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testNewtonCentimeter() throws {
        let expected = BigDecimal("0.01")
        let actual = try newtonCentimeterUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testNewtonMillimeter() throws {
        let expected = BigDecimal("0.001")
        let actual = try newtonMillimeterUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramForceMeter() throws {
        let expected = BigDecimal("9.80665")
        let actual = try kilogramForceMeterUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramForceCentimeter() throws {
        let expected = BigDecimal("0.0980665")
        let actual = try kilogramForceCentimeterUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramForceMillimeter() throws {
        let expected = BigDecimal("0.00980665")
        let actual = try kilogramForceMillimeterUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFootPound() throws {
        let expected = BigDecimal("1.3558179483")
        let actual = try footPoundUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 11)
    }

    func testFootKip() throws {
        let expected = BigDecimal("1355.8179483")
        let actual = try footKipUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 11)
    }

    func testInchPound() throws {
        let expected = BigDecimal("0.112984829")
        let actual = try inchPoundUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 9)
    }

    func testInchKip() throws {
        let expected = BigDecimal("112.984829")
        let actual = try inchKipUnit.convertTo(1, to: newtonMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 9)
    }
}
