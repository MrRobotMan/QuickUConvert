import XCTest
@testable import QuickUConvert

/// Ported from TestRegex.kt.
final class NumberInputTests: XCTestCase {
    func testValidSimpleNumber() {
        XCTAssertTrue(NumberInput.isValidInProgress("12345"))
    }

    func testValidSimpleNegativeNumber() {
        XCTAssertTrue(NumberInput.isValidInProgress("-12345"))
    }

    func testValidSimpleDecimalNumber() {
        XCTAssertTrue(NumberInput.isValidInProgress("123.45"))
    }

    func testValidSimpleNegativeDecimalNumber() {
        XCTAssertTrue(NumberInput.isValidInProgress("-123.45"))
    }

    func testValidExponentNumber() {
        XCTAssertTrue(NumberInput.isValidInProgress("123435E4"))
    }

    func testInvalidNumber() {
        XCTAssertFalse(NumberInput.isValidInProgress("123,435"))
    }
}
