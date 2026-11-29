import XCTest
import SwiftUI
@testable import QuickUConvert

final class ThemeColorsTests: XCTestCase {
    func testContrastTextIsWhiteOnDarkAndDarkOnLight() {
        XCTAssertEqual(Color(argb: 0xFF3D5A99).contrastText().argb, Color.white.argb)
        XCTAssertEqual(Color(argb: 0xFFC99C2C).contrastText().argb, Color(argb: 0xFF1A1A1A).argb)
    }

    func testEveryPresetIsReadableAsTextOnBothThemes() {
        for preset in presetPrimaryColors {
            XCTAssertGreaterThanOrEqual(contrastRatio(preset.readable(on: lightCard), lightCard), 4.5, "\(preset) on light")
            XCTAssertGreaterThanOrEqual(contrastRatio(preset.readable(on: darkCard), darkCard), 4.5, "\(preset) on dark")
        }
    }

    func testReadableColourIsLeftAloneWhenAlreadyReadable() {
        let navy = Color(argb: 0xFF1E3A5F)
        XCTAssertEqual(navy.argb, navy.readable(on: lightCard).argb)
    }

    func testHexFormatting() {
        XCTAssertEqual(Color(argb: 0xFF3D5A99).hexString, "#3D5A99")
        XCTAssertEqual(Color.black.hexString, "#000000")
    }

    func testDefaultPrimaryIsAPreset() {
        let defaultColor = Color(argb: SettingsStore.defaultPrimaryColorARGB)
        XCTAssertTrue(presetPrimaryColors.contains { $0.argb == defaultColor.argb })
    }
}
