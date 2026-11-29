import XCTest
import BigDecimal
@testable import QuickUConvert

final class MassTests: XCTestCase {
    func testGram() throws {
        let expected = BigDecimal("0.001")
        let actual = try gramUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMilligram() throws {
        let expected = BigDecimal("1E-6")
        let actual = try milligramUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPoundMass() throws {
        let expected = BigDecimal("0.45359237")
        let actual = try poundMassUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testOunce() throws {
        let expected = BigDecimal("0.028349523125")
        let actual = try ounceUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testStone() throws {
        let expected = BigDecimal("6.3502932")
        let actual = try stoneUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 8)
    }

    func testHundredweightShort() throws {
        let expected = BigDecimal("45.359237")
        let actual = try hundredweightShortUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testHundredweightLong() throws {
        let expected = BigDecimal("50.8023454")
        let actual = try hundredweightLongUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 9)
    }

    func testGrain() throws {
        let expected = BigDecimal("6.479891E-5")
        let actual = try grainUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testShortTon() throws {
        let expected = BigDecimal("907.18474")
        let actual = try shortTonUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testLongTon() throws {
        let expected = BigDecimal("1016.0469088")
        let actual = try longTonUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTonne() throws {
        let expected = BigDecimal("1000.0")
        let actual = try tonneUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testCarat() throws {
        let expected = BigDecimal("0.0002")
        let actual = try caratUnit.convertTo(1, to: kilogramUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
