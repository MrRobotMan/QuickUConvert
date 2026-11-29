import XCTest
import BigDecimal
@testable import QuickUConvert

final class VolumeTests: XCTestCase {
    func testLiter() throws {
        let expected = BigDecimal("1E-3")
        let actual = try literUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testDeciliter() throws {
        let expected = BigDecimal("1E-4")
        let actual = try deciliterUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCubicCentimeter() throws {
        let expected = BigDecimal("1E-6")
        let actual = try cubicCentimeterUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCubicMillimeter() throws {
        let expected = BigDecimal("1E-9")
        let actual = try cubicMillimeterUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCubicInch() throws {
        let expected = BigDecimal("0.000016387064")
        let actual = try cubicInchUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCubicFoot() throws {
        let expected = BigDecimal("0.028316846592")
        let actual = try cubicFootUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCubicYard() throws {
        let expected = BigDecimal("0.76455486")
        let actual = try cubicYardUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 8)
    }

    func testAcreFoot() throws {
        let expected = BigDecimal("1233.4818375")
        let actual = try acreFootUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 11)
    }

    func testGallon() throws {
        let expected = BigDecimal("0.003785411784")
        let actual = try gallonUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testWetBarrel() throws {
        let expected = BigDecimal("0.11924")
        let actual = try wetBarrelUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 5)
    }

    func testWetQuart() throws {
        let expected = BigDecimal("0.000946352946")
        let actual = try wetQuartUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testWetPint() throws {
        let expected = BigDecimal("0.000473176473")
        let actual = try wetPintUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCup() throws {
        let expected = BigDecimal("0.0002365882365")
        let actual = try cupUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFluidOunce() throws {
        let expected = BigDecimal("0.0000295735295625")
        let actual = try fluidOunceUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTablespoon() throws {
        let expected = BigDecimal("0.00001478676478125")
        let actual = try tablespoonUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTeaspoon() throws {
        let expected = BigDecimal("0.00000492892159375")
        let actual = try teaspoonUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testDryPint() throws {
        let expected = BigDecimal("0.0005506104713575")
        let actual = try dryPintUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testDryQuart() throws {
        let expected = BigDecimal("0.001101220942715")
        let actual = try dryQuartUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPeck() throws {
        let expected = BigDecimal("0.00880976754172")
        let actual = try peckUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testBushel() throws {
        let expected = BigDecimal("35.23907E-3")
        let actual = try bushelUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 7)
    }

    func testDryBarrel() throws {
        let expected = BigDecimal("0.115627123584")
        let actual = try dryBarrelUnit.convertTo(1, to: cubicMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
