import SwiftUI

/// Palette ported 1:1 (same hex values) from ui/theme/Color.kt.

// Brand
let brandBlue = Color(argb: 0xFF3D5A99)
let brandGold = Color(argb: 0xFFC49A2C)

// Light surfaces
let lightBackground = Color(argb: 0xFFF4F5F8)
let lightCard = Color(argb: 0xFFFFFFFF)
let lightText = Color(argb: 0xFF1A1A1A)
let lightMutedText = Color(argb: 0xFF5F6368)
let lightBorder = Color(argb: 0xFFCED4DA)
let lightOutline = Color(argb: 0xFF9AA0B0)

// Dark surfaces
let darkBackground = Color(argb: 0xFF1C1C1E)
let darkCard = Color(argb: 0xFF252528)
let darkInput = Color(argb: 0xFF2C2C2E)
let darkText = Color(argb: 0xFFE4E4E4)
let darkMutedText = Color(argb: 0xFF9E9EA0)
let darkBorder = Color(argb: 0xFF48484A)
let darkDivider = Color(argb: 0xFF3A3A3E)

/// Same swatches as the Kotlin app's `PresetPrimaryColors`.
let presetPrimaryColors: [Color] = [
    "1E3A5F", "3D5A99", "2563EB", "0EA5E9", "0F766E", "16A34A", "15803D", "374151",
    "C99C2C", "EA580C", "DC2626", "7F1D1D", "6D28D9", "DB2777", "78716C", "111827"
].map { Color(rgbHex: $0) }
