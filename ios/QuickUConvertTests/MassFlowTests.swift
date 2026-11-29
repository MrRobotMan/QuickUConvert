import XCTest
import BigDecimal
@testable import QuickUConvert

final class MassFlowTests: XCTestCase {
    func testKilogramPerMinute() throws {
        let expected = BigDecimal(1).dividing(by: 60)
        let actual = try kilogramPerMinuteUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testKilogramPerHour() throws {
        let expected = BigDecimal(1).dividing(by: 3600)
        let actual = try kilogramPerHourUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testGramPerSecond() throws {
        let expected = BigDecimal(1).dividing(by: 1000)
        let actual = try gramPerSecondUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGramPerMinute() throws {
        let expected = BigDecimal(1).dividing(by: 60_000)
        let actual = try gramPerMinuteUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testGramPerHour() throws {
        let expected = BigDecimal(1).dividing(by: 3_600_000)
        let actual = try gramPerHourUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testPoundPerSecond() throws {
        let expected = BigDecimal("0.45359237")
        let actual = try poundPerSecondUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testPoundPerMinute() throws {
        let expected = BigDecimal("0.45359237").dividing(by: 60)
        let actual = try poundPerMinuteUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testPoundPerHour() throws {
        let expected = BigDecimal("0.45359237").dividing(by: 3600)
        let actual = try poundPerHourUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testOuncePerSecond() throws {
        let expected = BigDecimal("0.028349523125")
        let actual = try ouncePerSecondUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testOuncePerMinute() throws {
        let expected = BigDecimal("0.00047249205208333333333")
        let actual = try ouncePerMinuteUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testOuncePerHour() throws {
        let expected = BigDecimal("0.00000787486753472222199")
        let actual = try ouncePerHourUnit.convertTo(1, to: kilogramPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }
}
