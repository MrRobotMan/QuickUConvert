import XCTest
import BigDecimal
@testable import QuickUConvert

final class StiffnessTests: XCTestCase {
    func testNewtonPerCentimeter() throws {
        let expected: BigDecimal = 100
        let actual = try newtonPerCentimeterUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testNewtonPerMillimeter() throws {
        let expected: BigDecimal = 1000
        let actual = try newtonPerMillimeterUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilonewtonPerMillimeter() throws {
        let expected: BigDecimal = 1_000_000
        let actual = try kilonewtonPerMillimeterUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramPerMeter() throws {
        let expected = BigDecimal("9.80665")
        let actual = try kilogramPerMeterUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testKilogramPerMillimeter() throws {
        let expected = BigDecimal("9806.65")
        let actual = try kilogramPerMillimeterUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected)
    }

    func testPoundPerInch() throws {
        let expected = BigDecimal("175.1268352465")
        let actual = try poundPerInchUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 13)
    }

    func testPoundPerFoot() throws {
        let expected = BigDecimal("14.5939029372")
        let actual = try poundPerFootUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 12)
    }

    func testKipPerInch() throws {
        let expected = BigDecimal("175126.8352465")
        let actual = try kipPerInchUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 13)
    }

    func testKipPerFoot() throws {
        let expected = BigDecimal("14593.9029372")
        let actual = try kipPerFootUnit.convertTo(1, to: newtonPerMeterUnit)
        assertBigDecimalEqual(actual, expected, significantDigits: 12)
    }
}
