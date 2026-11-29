import XCTest
import BigDecimal
@testable import QuickUConvert

final class AreaTests: XCTestCase {
    func testSquareKilometer() throws {
        let expected: BigDecimal = 1_000_000
        let actual = try squareKilometerUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testSquareCentimeter() throws {
        let expected = BigDecimal("1E-4")
        let actual = try squareCentimeterUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testSquareMillimeter() throws {
        let expected = BigDecimal("1E-6")
        let actual = try squareMillimeterUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testSquareMile() throws {
        let expected = BigDecimal("2589988.110336")
        let actual = try squareMileUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testSquareYard() throws {
        let expected = BigDecimal("0.8361274")
        let actual = try squareYardUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 7)
    }

    func testSquareFoot() throws {
        let expected = BigDecimal("0.092903")
        let actual = try squareFootUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 6)
    }

    func testSquareInch() throws {
        let expected = BigDecimal("0.00064516")
        let actual = try squareInchUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testHectare() throws {
        let expected: BigDecimal = 10_000
        let actual = try hectareUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testAcre() throws {
        let expected = BigDecimal("4046.8564224")
        let actual = try acreUnit.convertTo(1, to: squareMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
