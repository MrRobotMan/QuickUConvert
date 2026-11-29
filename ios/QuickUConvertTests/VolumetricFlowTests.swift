import XCTest
import BigDecimal
@testable import QuickUConvert

final class VolumetricFlowTests: XCTestCase {
    func testCubicMeterPerMinute() throws {
        let expected = BigDecimal(1).dividing(by: 60)
        let actual = try cubicMeterPerMinuteUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testCubicMeterPerHour() throws {
        let expected = BigDecimal(1).dividing(by: 3600)
        let actual = try cubicMeterPerHourUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testLiterPerSecond() throws {
        let expected = BigDecimal(1).dividing(by: 1000)
        let actual = try literPerSecondUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testLiterPerMinute() throws {
        let expected = BigDecimal(1).dividing(by: 60_000)
        let actual = try literPerMinuteUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testLiterPerHour() throws {
        let expected = BigDecimal(1).dividing(by: 3_600_000)
        let actual = try literPerHourUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testCubicFootPerSecond() throws {
        let expected = BigDecimal("0.028316846592")
        let actual = try cubicFootPerSecondUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCubicFootPerMinute() throws {
        let expected = BigDecimal("0.028316846592").dividing(by: 60)
        let actual = try cubicFootPerMinuteUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testCubicFootPerHour() throws {
        let expected = BigDecimal("0.028316846592").dividing(by: 3600)
        let actual = try cubicFootPerHourUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testGallonPerMinute() throws {
        let expected = BigDecimal("0.003785411784").dividing(by: 60)
        let actual = try gallonPerMinuteUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testGallonPerHour() throws {
        let expected = BigDecimal("0.00000105150327333333333")
        let actual = try gallonPerHourUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testBarrelPerHour() throws {
        let expected = BigDecimal("0.119240471196").dividing(by: 3600)
        let actual = try barrelPerHourUnit.convertTo(1, to: cubicMeterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }
}
