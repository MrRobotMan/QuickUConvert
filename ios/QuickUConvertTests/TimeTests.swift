import XCTest
import BigDecimal
@testable import QuickUConvert

final class TimeTests: XCTestCase {
    func testMillisecond() throws {
        let expected = BigDecimal("0.001")
        let actual = try millisecondUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMicrosecond() throws {
        let expected = BigDecimal("1E-6")
        let actual = try microsecondUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testNanosecond() throws {
        let expected = BigDecimal("1E-9")
        let actual = try nanosecondUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMinute() throws {
        let expected: BigDecimal = 60
        let actual = try minuteUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testHour() throws {
        let expected: BigDecimal = 3600
        let actual = try hourUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testDay() throws {
        let expected: BigDecimal = 86400
        let actual = try dayUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testYear() throws {
        let expected: BigDecimal = 31_557_600
        let actual = try yearUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testWeek() throws {
        let expected: BigDecimal = 604_800
        let actual = try weekUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMonth() throws {
        let expected: BigDecimal = 2_629_800
        let actual = try monthUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testDecade() throws {
        let expected: BigDecimal = 315_576_000
        let actual = try decadeUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCentury() throws {
        let expected: BigDecimal = 3_155_760_000
        let actual = try centuryUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFortnight() throws {
        let expected: BigDecimal = 1_209_600
        let actual = try fortnightUnit.convertTo(1, to: secondUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
