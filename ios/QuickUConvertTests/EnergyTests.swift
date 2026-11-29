import XCTest
import BigDecimal
@testable import QuickUConvert

final class EnergyTests: XCTestCase {
    func testKiloJoule() throws {
        let expected: BigDecimal = 1_000
        let actual = try kiloJouleUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMegaJoule() throws {
        let expected: BigDecimal = 1_000_000
        let actual = try megaJouleUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKiloWattHour() throws {
        let expected: BigDecimal = 3_600_000
        let actual = try kiloWattHourUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCalorie() throws {
        let expected = BigDecimal("4.1868")
        let actual = try calorieUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKiloCalorie() throws {
        let expected = BigDecimal("4186.8")
        let actual = try kiloCalorieUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testBtu() throws {
        let expected = BigDecimal("1055.05585262")
        let actual = try btuUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKiloBtu() throws {
        let expected = BigDecimal("1055055.85262")
        let actual = try kiloBtuUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testErg() throws {
        let expected = BigDecimal("1E-7")
        let actual = try ergUnit.convertTo(1, to: jouleUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
