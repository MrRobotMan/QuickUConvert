import SwiftUI

/// Semantic colour roles used by the views, derived from one brand colour.
/// Ported from the Material3 `ColorScheme` roles actually used by the
/// Kotlin app (`darkScheme`/`lightScheme` in Theme.kt).
struct AppColors {
    let primary: Color
    let onPrimary: Color
    let primaryContainer: Color
    let onPrimaryContainer: Color
    let secondaryContainer: Color
    let onSecondaryContainer: Color
    let tertiary: Color
    let background: Color
    let onBackground: Color
    let surface: Color
    let onSurface: Color
    let surfaceVariant: Color
    let onSurfaceVariant: Color
    let surfaceContainer: Color
    let surfaceContainerHigh: Color
    let surfaceContainerHighest: Color
    let outline: Color
    let outlineVariant: Color
}

// Everything blue in the UI derives from one user-chosen primary colour.
// Two roles: secondaryContainer/primaryContainer are the exact brand colour
// (header bars, selected chips, toggles) with an on-colour chosen by
// luminance; primary is the brand colour nudged until it reads as text on
// the page background, since a dark navy is unreadable in dark mode and a
// pale yellow is unreadable in light mode.
func darkScheme(brand: Color) -> AppColors {
    let text = brand.readable(on: darkCard)
    return AppColors(
        primary: text,
        onPrimary: text.contrastText(),
        primaryContainer: brand,
        onPrimaryContainer: brand.contrastText(),
        secondaryContainer: brand,
        onSecondaryContainer: brand.contrastText(),
        tertiary: brandGold,
        background: darkBackground,
        onBackground: darkText,
        surface: darkBackground,
        onSurface: darkText,
        surfaceVariant: darkInput,
        onSurfaceVariant: darkMutedText,
        surfaceContainer: darkCard,
        surfaceContainerHigh: darkCard,
        surfaceContainerHighest: darkInput,
        outline: darkBorder,
        outlineVariant: darkDivider
    )
}

func lightScheme(brand: Color) -> AppColors {
    let text = brand.readable(on: lightCard)
    let veryLight = brand.mixed(with: .white, amount: 0.9)
    return AppColors(
        primary: text,
        onPrimary: text.contrastText(),
        primaryContainer: brand,
        onPrimaryContainer: brand.contrastText(),
        secondaryContainer: brand,
        onSecondaryContainer: brand.contrastText(),
        tertiary: brandGold,
        background: lightBackground,
        onBackground: lightText,
        surface: lightBackground,
        onSurface: lightText,
        surfaceVariant: veryLight,
        onSurfaceVariant: lightMutedText,
        surfaceContainer: lightCard,
        surfaceContainerHigh: lightCard,
        surfaceContainerHighest: veryLight,
        outline: lightOutline,
        outlineVariant: lightBorder
    )
}

private struct AppColorsKey: EnvironmentKey {
    static let defaultValue = lightScheme(brand: brandBlue)
}

extension EnvironmentValues {
    var appColors: AppColors {
        get { self[AppColorsKey.self] }
        set { self[AppColorsKey.self] = newValue }
    }
}

/// Boxy corners (~6pt), matching the Android app's shapes.
let boxyCornerRadius: CGFloat = 6

/// Applies the derived colour scheme (and forces light/dark, bypassing the
/// system when the user picked one explicitly) to its content. Ported from
/// `QuickUConvertTheme` in Theme.kt.
struct QuickUConvertTheme<Content: View>: View {
    let themeMode: ThemeMode
    let primaryColor: Color
    @Environment(\.colorScheme) private var systemColorScheme
    @ViewBuilder let content: () -> Content

    private var isDark: Bool {
        switch themeMode {
        case .light: return false
        case .dark: return true
        case .system: return systemColorScheme == .dark
        }
    }

    private var colorSchemeOverride: ColorScheme? {
        switch themeMode {
        case .light: return .light
        case .dark: return .dark
        case .system: return nil
        }
    }

    var body: some View {
        let colors = isDark ? darkScheme(brand: primaryColor) : lightScheme(brand: primaryColor)
        content()
            .environment(\.appColors, colors)
            .preferredColorScheme(colorSchemeOverride)
            .tint(colors.primary)
    }
}
