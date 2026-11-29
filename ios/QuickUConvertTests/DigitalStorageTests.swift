import XCTest
import BigDecimal
@testable import QuickUConvert

final class DigitalStorageTests: XCTestCase {
    func testByte() throws {
        let expected: BigDecimal = 8
        let actual = try byteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKiloByte() throws {
        let expected: BigDecimal = 8_000
        let actual = try kiloByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMegaByte() throws {
        let expected: BigDecimal = 8_000_000
        let actual = try megaByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGigaByte() throws {
        let expected: BigDecimal = 8_000_000_000
        let actual = try gigaByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTeraByte() throws {
        let expected: BigDecimal = 8_000_000_000_000
        let actual = try teraByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPetaByte() throws {
        let expected: BigDecimal = 8_000_000_000_000_000
        let actual = try petaByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testExaByte() throws {
        let expected: BigDecimal = BigDecimal(8) * BigDecimal(1_000_000_000_000_000_000)
        let actual = try exaByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKibiByte() throws {
        let expected: BigDecimal = 1024 * 8
        let actual = try kibiByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMebiByte() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(2) * 8
        let actual = try mebiByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGibiByte() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(3) * 8
        let actual = try gibiByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTebiByte() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(4) * 8
        let actual = try tebiByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPebiByte() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(5) * 8
        let actual = try pebiByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testExbiByte() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(6) * 8
        let actual = try exbiByteUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKiloBit() throws {
        let expected: BigDecimal = 1_000
        let actual = try kiloBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMegaBit() throws {
        let expected: BigDecimal = 1_000_000
        let actual = try megaBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGigaBit() throws {
        let expected: BigDecimal = 1_000_000_000
        let actual = try gigaBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTeraBit() throws {
        let expected: BigDecimal = 1_000_000_000_000
        let actual = try teraBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPetaBit() throws {
        let expected: BigDecimal = 1_000_000_000_000_000
        let actual = try petaBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testExaBit() throws {
        let expected: BigDecimal = 1_000_000_000_000_000_000
        let actual = try exaBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKibiBit() throws {
        let expected: BigDecimal = 1024
        let actual = try kibiBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testMebiBit() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(2)
        let actual = try mebiBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testGibiBit() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(3)
        let actual = try gibiBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testTebiBit() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(4)
        let actual = try tebiBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPebiBit() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(5)
        let actual = try pebiBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testExbiBit() throws {
        let expected: BigDecimal = BigDecimal(1024).pow(6)
        let actual = try exbiBitUnit.convertTo(1, to: bitUnit)
        assertBigDecimalEqual(actual, expected)
    }
}
