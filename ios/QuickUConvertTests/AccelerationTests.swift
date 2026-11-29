import XCTest
import BigDecimal
@testable import QuickUConvert

final class AccelerationTests: XCTestCase {
    func testInchPerSecondSquared() throws {
        let expected = BigDecimal("0.0254")
        let actual = try inchPerSecondSquaredUnit.convertTo(1, to: meterPerSecondSquaredUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testFootPerSecondSquared() throws {
        let expected = BigDecimal("0.3048")
        let actual = try footPerSecondSquaredUnit.convertTo(1, to: meterPerSecondSquaredUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCentimeterPerSecondSquared() throws {
        let expected = BigDecimal("0.01")
        let actual = try centimeterPerSecondSquaredUnit.convertTo(1, to: meterPerSecondSquaredUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMillimeterPerSecondSquared() throws {
        let expected = BigDecimal("0.001")
        let actual = try millimeterPerSecondSquaredUnit.convertTo(1, to: meterPerSecondSquaredUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testEarthGravity() throws {
        let expected = BigDecimal("9.80665")
        let actual = try earthGravityUnit.convertTo(1, to: meterPerSecondSquaredUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
