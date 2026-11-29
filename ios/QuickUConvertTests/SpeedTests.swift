import XCTest
import BigDecimal
@testable import QuickUConvert

final class SpeedTests: XCTestCase {
    func testMeterPerMinute() throws {
        let expected = BigDecimal(1).dividing(by: 60)
        let actual = try meterPerMinuteUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testCentimeterPerSecond() throws {
        let expected = BigDecimal(1).dividing(by: 100)
        let actual = try centimeterPerSecondUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCentimeterPerMinute() throws {
        let expected = BigDecimal(1).dividing(by: 6000)
        let actual = try centimeterPerMinuteUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testInchPerSecond() throws {
        let expected = BigDecimal("0.0254")
        let actual = try inchPerSecondUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testInchPerMinute() throws {
        let expected = BigDecimal("0.0004233333333333333333")
        let actual = try inchPerMinuteUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testFootPerSecond() throws {
        let expected = BigDecimal("0.3048")
        let actual = try footPerSecondUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFootPerMinute() throws {
        let expected = BigDecimal("0.3048").dividing(by: 60)
        let actual = try footPerMinuteUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testYardPerSecond() throws {
        let expected = BigDecimal("0.9144")
        let actual = try yardPerSecondUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testYardPerMinute() throws {
        let expected = BigDecimal("0.9144").dividing(by: 60)
        let actual = try yardPerMinuteUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testMilePerHour() throws {
        let expected = BigDecimal("0.44704")
        let actual = try milePerHourUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }

    func testKilometerPerHour() throws {
        let expected = BigDecimal(1).dividing(by: BigDecimal("3.6"))
        let actual = try kilometerPerHourUnit.convertTo(1, to: meterPerSecondUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 16)
    }
}
