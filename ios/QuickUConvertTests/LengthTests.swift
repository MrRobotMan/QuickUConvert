import XCTest
import BigDecimal
@testable import QuickUConvert

final class LengthTests: XCTestCase {
    func testKilometer() throws {
        let expected: BigDecimal = 1000
        let actual = try kilometerUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCentimeter() throws {
        let expected = BigDecimal("0.01")
        let actual = try centimeterUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMillimeter() throws {
        let expected = BigDecimal("0.001")
        let actual = try millimeterUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMicrometer() throws {
        let expected = BigDecimal("1E-6")
        let actual = try micrometerUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testNanometer() throws {
        let expected = BigDecimal("1E-9")
        let actual = try nanometerUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testInch() throws {
        let expected = BigDecimal("0.0254")
        let actual = try inchUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFoot() throws {
        let expected = BigDecimal("0.3048")
        let actual = try footUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testYard() throws {
        let expected = BigDecimal("0.9144")
        let actual = try yardUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMile() throws {
        let expected = BigDecimal("1609.344")
        let actual = try mileUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testThou() throws {
        let expected = BigDecimal("0.0000254")
        let actual = try thouUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testNauticalMile() throws {
        let expected: BigDecimal = 1852
        let actual = try nauticalMileUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFathom() throws {
        let expected = BigDecimal("1.8288")
        let actual = try fathomUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testRod() throws {
        let expected = BigDecimal("5.0292")
        let actual = try rodUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testChain() throws {
        let expected = BigDecimal("20.1168")
        let actual = try chainUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFurlong() throws {
        let expected = BigDecimal("201.168")
        let actual = try furlongUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testAngstrom() throws {
        let expected = BigDecimal("1E-10")
        let actual = try angstromUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testLightYear() throws {
        let expected = speedOfLight * 60 * 60 * 24 * BigDecimal("365.25")
        let actual = try lightYearUnit.convertTo(1, to: meterUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
