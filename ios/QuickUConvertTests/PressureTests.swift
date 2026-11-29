import XCTest
import BigDecimal
@testable import QuickUConvert

final class PressureTests: XCTestCase {
    func testKiloPascal() throws {
        let expected: BigDecimal = 1000
        let actual = try kiloPascalUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMegaPascal() throws {
        let expected: BigDecimal = 1_000_000
        let actual = try megaPascalUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGigaPascal() throws {
        let expected: BigDecimal = 1_000_000_000
        let actual = try gigaPascalUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramPerSquareCentimeter() throws {
        let expected = BigDecimal("9.80665")
        let actual = try kilogramPerSquareCentimeterUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGramPerSquareCentimeter() throws {
        let expected = BigDecimal("98.0665")
        let actual = try gramPerSquareCentimeterUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testDynePerSquareCentimeter() throws {
        let expected = BigDecimal("0.1")
        let actual = try dynePerSquareCentimeterUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testBar() throws {
        let expected: BigDecimal = 100_000
        let actual = try barUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testAtmosphere() throws {
        let expected: BigDecimal = 101_325
        let actual = try atmosphereUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPoundPerSquareInch() throws {
        let expected = BigDecimal("6894.7572931684")
        let actual = try poundPerSquareInchUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 12)
    }

    func testKipPerSquareInch() throws {
        let expected = BigDecimal("6894757.2931684")
        let actual = try kipPerSquareInchUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 12)
    }

    func testPoundPerSquareFoot() throws {
        let expected = BigDecimal("47.880259")
        let actual = try poundPerSquareFootUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 9)
    }

    func testInchOfWater() throws {
        let expected = BigDecimal("248.8348393")
        let actual = try inchOfWaterUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 10)
    }

    func testFootOfWater() throws {
        let expected = BigDecimal("2986.0180717")
        let actual = try footOfWaterUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 11)
    }

    func testInchOfMercury() throws {
        let expected = BigDecimal("3386.3886403")
        let actual = try inchOfMercuryUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 11)
    }

    func testMillimeterOfMercury() throws {
        let expected = BigDecimal("133.3223874")
        let actual = try millimeterOfMercuryUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 10)
    }

    func testMillimeterOfWater() throws {
        let expected = BigDecimal("9.80665")
        let actual = try millimeterOfWaterUnit.convertTo(1, to: pascalUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
