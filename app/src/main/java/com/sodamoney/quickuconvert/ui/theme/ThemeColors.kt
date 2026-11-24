package com.sodamoney.quickuconvert.ui.theme

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.luminance

// Helpers for deriving a full colour scheme from one user-chosen primary colour,
// mirroring applyTheme()/contrastText() in Quick Project Estimator.

/** Same swatches as Quick Project Estimator's presetColors, with this app's default in place of its own. */
val PresetPrimaryColors: List<Color> = listOf(
    "1E3A5F", "3D5A99", "2563EB", "0EA5E9", "0F766E", "16A34A", "15803D", "374151",
    "C99C2C", "EA580C", "DC2626", "7F1D1D", "6D28D9", "DB2777", "78716C", "111827"
).map { Color(0xFF000000 or it.toLong(16)) }

/** Text/icon colour to put on top of [this] (dark on light colours, white on dark ones). */
fun Color.contrastText(): Color {
    val luma = 0.299f * red * 255f + 0.587f * green * 255f + 0.114f * blue * 255f
    return if (luma > 150f) Color(0xFF1A1A1A) else Color.White
}

/** [this] blended [amount] (0..1) toward [other]. */
fun Color.mixWith(other: Color, amount: Float): Color = Color(
    red = red + (other.red - red) * amount,
    green = green + (other.green - green) * amount,
    blue = blue + (other.blue - blue) * amount,
    alpha = 1f
)

/** WCAG contrast ratio between two colours (1..21). */
fun contrastRatio(a: Color, b: Color): Float {
    val la = a.luminance()
    val lb = b.luminance()
    return (maxOf(la, lb) + 0.05f) / (minOf(la, lb) + 0.05f)
}

/**
 * [this] nudged toward white (for dark surfaces) or black (for light ones) until it
 * reads clearly as text/icons on [background]. Colours that already read fine are
 * returned untouched.
 */
fun Color.readableOn(background: Color, minRatio: Float = 4.5f): Color {
    val target = if (background.luminance() < 0.5f) Color.White else Color.Black
    var c = this
    var step = 0
    while (contrastRatio(c, background) < minRatio && step < 20) {
        step++
        c = this.mixWith(target, step * 0.05f)
    }
    return c
}

fun Color.toHex(): String =
    "#%02X%02X%02X".format((red * 255f + 0.5f).toInt(), (green * 255f + 0.5f).toInt(), (blue * 255f + 0.5f).toInt())
