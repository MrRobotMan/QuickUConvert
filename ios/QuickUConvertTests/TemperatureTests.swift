import XCTest
import BigDecimal
@testable import QuickUConvert

final class TemperatureTests: XCTestCase {
    func testFromCentigrade() throws {
        let expected = BigDecimal("274.15")
        let actual = try centigradeUnit.convertTo(1, to: kelvinUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFromFahrenheit() throws {
        let expected = BigDecimal("255.37")
        let actual = try fahrenheitUnit.convertTo(0, to: kelvinUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 5)
    }

    func testFromRankine() throws {
        let expected = BigDecimal(1).dividing(by: BigDecimal("1.8"))
        let actual = try rankineUnit.convertTo(1, to: kelvinUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testToCentigrade() throws {
        let expected = BigDecimal("-173.15")
        let actual = try kelvinUnit.convertTo(100, to: centigradeUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testToFahrenheit() throws {
        let expected = BigDecimal("-279.67")
        let actual = try kelvinUnit.convertTo(100, to: fahrenheitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testToRankine() throws {
        let expected: BigDecimal = 180
        let actual = try kelvinUnit.convertTo(100, to: rankineUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTemperatureConversion() throws {
        let expected: BigDecimal = 104
        let kelvin = BigDecimal("313.15")
        assertBigDecimalEqual(kelvin, centigradeUnit.standardize(BigDecimal("40.0")))
        assertBigDecimalEqual(kelvin, fahrenheitUnit.standardize(BigDecimal("104.0")))
        let actual = try centigradeUnit.convertTo(BigDecimal("40.0"), to: fahrenheitUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
