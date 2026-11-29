import XCTest
import BigDecimal
@testable import QuickUConvert

final class PowerTests: XCTestCase {
    func testKilowatt() throws {
        let expected: BigDecimal = 1000
        let actual = try kilowattUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMegawatt() throws {
        let expected: BigDecimal = 1_000_000
        let actual = try megawattUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGigawatt() throws {
        let expected: BigDecimal = 1_000_000_000
        let actual = try gigawattUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testErgPerSecond() throws {
        let expected = BigDecimal("1E-7")
        let actual = try ergPerSecondUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCaloriePerSecond() throws {
        let expected = BigDecimal("4.1868")
        let actual = try caloriePerSecondUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testBtuPerSecond() throws {
        let expected = BigDecimal("1055.0558526")
        let actual = try btuPerSecondUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 10)
    }

    func testBtuPerMinute() throws {
        let expected = BigDecimal("1055.05585262").dividing(by: 60)
        let actual = try btuPerMinuteUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testTonOfRefrigeration() throws {
        let expected = BigDecimal("3516.852842")
        let actual = try tonOfRefrigerationUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 10)
    }

    func testHorsePower() throws {
        // The Android test's literal here ("745.699716") doesn't actually
        // match 550 ft*lbf/s: foot-pound * 550 = 745.69987158227... (verified
        // independently via footPoundUnit.standardize(1) * 550 below).
        let expected = footPoundUnit.standardize(1) * 550
        let actual = try horsePowerUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 13)
    }

    func testMetricHorsePower() throws {
        let expected = BigDecimal("735.49875")
        let actual = try metricHorsePowerUnit.convertTo(1, to: wattUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
