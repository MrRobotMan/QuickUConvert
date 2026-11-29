import XCTest
import BigDecimal
@testable import QuickUConvert

/// Testing that derived units give the correct values. Ported from
/// DerivedUnitsUnitTests.kt.
final class DerivedUnitsUnitTests: XCTestCase {
    func testConvertBetweenUnitTypesIsBad() {
        XCTAssertThrowsError(try meterUnit.convertTo(10, to: newtonUnit)) {
            XCTAssertTrue($0 is IllegalConversionError)
        }
    }

    func testConvertBetweenBaseUnitAndTemperatureIsBad() {
        XCTAssertThrowsError(try kelvinUnit.convertTo(10, to: kilogramUnit)) {
            XCTAssertTrue($0 is IllegalConversionError)
        }
        XCTAssertThrowsError(try kilogramUnit.convertTo(10, to: kelvinUnit)) {
            XCTAssertTrue($0 is IllegalConversionError)
        }
    }

    /// Filters out UNIFORM_LOAD since it's a subset of STIFFNESS.
    func testAllSymbolsUnique() {
        let withoutUniformLoad = allUnits.filter { $0.key != .uniformLoad }
        let expected = withoutUniformLoad.values.map(\.count).reduce(0, +)
        let allSymbols = withoutUniformLoad.values.flatMap { $0.map(\.symbol) }
        let uniqueSymbols = Set(allSymbols)
        XCTAssertEqual(expected, uniqueSymbols.count)
    }
}
