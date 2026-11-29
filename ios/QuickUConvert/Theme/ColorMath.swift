import SwiftUI
import UIKit

/// Helpers for deriving a full colour scheme from one user-chosen primary
/// colour. Ported 1:1 from ui/theme/ThemeColors.kt.
extension Color {
    init(argb: UInt32) {
        let r = Double((argb >> 16) & 0xFF) / 255
        let g = Double((argb >> 8) & 0xFF) / 255
        let b = Double(argb & 0xFF) / 255
        let a = Double((argb >> 24) & 0xFF) / 255
        self = Color(.sRGB, red: r, green: g, blue: b, opacity: a)
    }

    init(rgbHex hex: String) {
        self = Color(argb: 0xFF00_0000 | (UInt32(hex, radix: 16) ?? 0))
    }

    /// Opaque ARGB representation (this app's primary colour is always opaque).
    var argb: UInt32 {
        let c = components
        let r = UInt32((c.r * 255).rounded())
        let g = UInt32((c.g * 255).rounded())
        let b = UInt32((c.b * 255).rounded())
        return 0xFF00_0000 | (r << 16) | (g << 8) | b
    }

    fileprivate var components: (r: Double, g: Double, b: Double, a: Double) {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        UIColor(self).getRed(&r, green: &g, blue: &b, alpha: &a)
        return (Double(r), Double(g), Double(b), Double(a))
    }

    /// WCAG relative luminance (0...1), matching Compose's `Color.luminance()`.
    var relativeLuminance: Double {
        func transform(_ c: Double) -> Double {
            c <= 0.03928 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4)
        }
        let c = components
        return 0.2126 * transform(c.r) + 0.7152 * transform(c.g) + 0.0722 * transform(c.b)
    }

    /// Text/icon colour to put on top of `self` (dark on light colours,
    /// white on dark ones). Uses the simple broadcast "luma" formula —
    /// distinct from `relativeLuminance` above, same as the Kotlin original.
    func contrastText() -> Color {
        let c = components
        let luma = 0.299 * c.r * 255 + 0.587 * c.g * 255 + 0.114 * c.b * 255
        return luma > 150 ? Color(argb: 0xFF1A1A1A) : .white
    }

    /// `self` blended `amount` (0...1) toward `other`.
    func mixed(with other: Color, amount: Double) -> Color {
        let a = components
        let b = other.components
        return Color(.sRGB,
                      red: a.r + (b.r - a.r) * amount,
                      green: a.g + (b.g - a.g) * amount,
                      blue: a.b + (b.b - a.b) * amount,
                      opacity: 1)
    }

    /// `self` nudged toward white (for dark surfaces) or black (for light
    /// ones) until it reads clearly as text/icons on `background`. Colours
    /// that already read fine are returned untouched.
    func readable(on background: Color, minRatio: Double = 4.5) -> Color {
        let target: Color = background.relativeLuminance < 0.5 ? .white : .black
        var c = self
        var step = 0
        while contrastRatio(c, background) < minRatio && step < 20 {
            step += 1
            c = mixed(with: target, amount: Double(step) * 0.05)
        }
        return c
    }

    var hexString: String {
        let c = components
        return String(format: "#%02X%02X%02X", Int(c.r * 255 + 0.5), Int(c.g * 255 + 0.5), Int(c.b * 255 + 0.5))
    }
}

/// WCAG contrast ratio between two colours (1...21).
func contrastRatio(_ a: Color, _ b: Color) -> Double {
    let la = a.relativeLuminance
    let lb = b.relativeLuminance
    return (max(la, lb) + 0.05) / (min(la, lb) + 0.05)
}
