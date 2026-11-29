import XCTest
import BigDecimal
@testable import QuickUConvert

final class DensityTests: XCTestCase {
    func testKilogramPerLiter() throws {
        let expected: BigDecimal = 1000
        let actual = try kilogramPerLiterUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramPerCubicCentimeter() throws {
        let expected: BigDecimal = 1_000_000
        let actual = try kilogramPerCubicCentimeterUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGramPerCubicCentimeter() throws {
        let expected: BigDecimal = 1000
        let actual = try gramPerCubicCentimeterUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMilligramPerDeciliter() throws {
        let expected = BigDecimal("0.01")
        let actual = try milligramPerDeciliterUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPoundPerCubicInch() throws {
        let expected = BigDecimal("27679.9047102")
        let actual = try poundPerCubicInchUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 12)
    }

    func testPoundPerCubicFoot() throws {
        let expected = BigDecimal("16.0184634")
        let actual = try poundPerCubicFootUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 9)
    }

    func testPoundPerCubicYard() throws {
        let expected = BigDecimal("0.5932764")
        let actual = try poundPerCubicYardUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 7)
    }

    func testPoundPerCubicGallon() throws {
        let expected = BigDecimal("119.8264273")
        let actual = try poundPerCubicGallonUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 10)
    }

    func testOuncePerCubicGallon() throws {
        let expected = BigDecimal("7.4891517")
        let actual = try ouncePerCubicGallonUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 8)
    }

    func testSpecificGravity() throws {
        let expected: BigDecimal = 1000
        let actual = try specificGravityUnit.convertTo(1, to: kilogramPerCubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
