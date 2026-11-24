package com.sodamoney.quickuconvert.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.ColorScheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp

// Everything blue in the UI derives from one user-chosen primary colour
// ([brand]). Two roles:
//  * secondaryContainer / primaryContainer are the exact brand colour — the
//    "header bar" fill (category selector, settings app bar, selected menu chip,
//    toggles) — with an on-colour chosen by luminance, so any colour stays legible.
//  * primary / secondary are the brand colour nudged until it reads as text and
//    icons on the page background, since a dark navy is unreadable on dark mode
//    and a pale yellow is unreadable on light mode.
fun darkScheme(brand: Color): ColorScheme {
    val text = brand.readableOn(DarkCard)
    return darkColorScheme(
        primary = text,
        onPrimary = text.contrastText(),
        primaryContainer = brand,
        onPrimaryContainer = brand.contrastText(),
        secondary = text,
        onSecondary = text.contrastText(),
        secondaryContainer = brand,
        onSecondaryContainer = brand.contrastText(),
        tertiary = BrandGold,
        onTertiary = Color(0xFF1A1A1A),
        tertiaryContainer = Color(0xFF4A3A0E),
        onTertiaryContainer = BrandGoldLight,
        background = DarkBackground,
        onBackground = DarkText,
        surface = DarkBackground,
        onSurface = DarkText,
        surfaceVariant = DarkInput,
        onSurfaceVariant = DarkMutedText,
        surfaceContainerLowest = DarkBackground,
        surfaceContainerLow = Color(0xFF202022),
        surfaceContainer = DarkCard,
        surfaceContainerHigh = DarkCard,
        surfaceContainerHighest = DarkInput,
        outline = DarkBorder,
        outlineVariant = DarkDivider
    )
}

fun lightScheme(brand: Color): ColorScheme {
    val text = brand.readableOn(LightCard)
    val veryLight = brand.mixWith(Color.White, 0.9f)
    return lightColorScheme(
        primary = text,
        onPrimary = text.contrastText(),
        primaryContainer = brand,
        onPrimaryContainer = brand.contrastText(),
        secondary = text,
        onSecondary = text.contrastText(),
        secondaryContainer = brand,
        onSecondaryContainer = brand.contrastText(),
        tertiary = BrandGold,
        onTertiary = Color(0xFF1A1A1A),
        tertiaryContainer = BrandGoldLight,
        onTertiaryContainer = Color(0xFF3B2D05),
        background = LightBackground,
        onBackground = LightText,
        surface = LightBackground,
        onSurface = LightText,
        surfaceVariant = veryLight,
        onSurfaceVariant = LightMutedText,
        surfaceContainerLowest = LightCard,
        surfaceContainerLow = LightBackground,
        surfaceContainer = LightCard,
        surfaceContainerHigh = LightCard,
        surfaceContainerHighest = veryLight,
        outline = Color(0xFF9AA0B0),
        outlineVariant = LightBorder
    )
}

// Boxy with small rounded corners (Bootstrap-style ~6dp), like Quick Project
// Estimator, instead of Material 3's very round defaults. Also governs dialogs
// (extraLarge) and tooltips/snackbars (extraSmall/small).
val BoxyShapes = Shapes(
    extraSmall = RoundedCornerShape(4.dp),
    small = RoundedCornerShape(4.dp),
    medium = RoundedCornerShape(6.dp),
    large = RoundedCornerShape(8.dp),
    extraLarge = RoundedCornerShape(8.dp)
)

@Composable
fun QuickUConvertTheme(
    themeMode: com.sodamoney.quickuconvert.ThemeMode = com.sodamoney.quickuconvert.ThemeMode.SYSTEM,
    primaryColor: Color = BrandBlue,
    content: @Composable () -> Unit
) {
    val darkTheme = when (themeMode) {
        com.sodamoney.quickuconvert.ThemeMode.LIGHT  -> false
        com.sodamoney.quickuconvert.ThemeMode.DARK   -> true
        com.sodamoney.quickuconvert.ThemeMode.SYSTEM -> isSystemInDarkTheme()
    }
    // Fixed palette (no Material You dynamic colour) so the app matches
    // Quick Project Estimator regardless of the user's wallpaper.
    val colorScheme = remember(darkTheme, primaryColor) {
        if (darkTheme) darkScheme(primaryColor) else lightScheme(primaryColor)
    }

    MaterialTheme(
        colorScheme = colorScheme,
        typography = Typography,
        shapes = BoxyShapes,
        content = content
    )
}
