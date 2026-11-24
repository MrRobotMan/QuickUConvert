package com.sodamoney.quickuconvert

import androidx.compose.ui.graphics.Color
import com.sodamoney.quickuconvert.ui.theme.DarkCard
import com.sodamoney.quickuconvert.ui.theme.LightCard
import com.sodamoney.quickuconvert.ui.theme.PresetPrimaryColors
import com.sodamoney.quickuconvert.ui.theme.contrastRatio
import com.sodamoney.quickuconvert.ui.theme.contrastText
import com.sodamoney.quickuconvert.ui.theme.readableOn
import com.sodamoney.quickuconvert.ui.theme.toHex
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class ThemeColorsTests {

    @Test
    fun contrastTextIsWhiteOnDarkAndDarkOnLight() {
        assertEquals(Color.White, Color(0xFF3D5A99).contrastText())
        assertEquals(Color(0xFF1A1A1A), Color(0xFFC99C2C).contrastText())
    }

    @Test
    fun everyPresetIsReadableAsTextOnBothThemes() {
        for (preset in PresetPrimaryColors) {
            assertTrue("$preset on light", contrastRatio(preset.readableOn(LightCard), LightCard) >= 4.5f)
            assertTrue("$preset on dark", contrastRatio(preset.readableOn(DarkCard), DarkCard) >= 4.5f)
        }
    }

    @Test
    fun readableColourIsLeftAloneWhenAlreadyReadable() {
        val navy = Color(0xFF1E3A5F)
        assertEquals(navy, navy.readableOn(LightCard))
    }

    @Test
    fun hexFormatting() {
        assertEquals("#3D5A99", Color(0xFF3D5A99).toHex())
        assertEquals("#000000", Color.Black.toHex())
    }

    @Test
    fun defaultPrimaryIsAPreset() {
        assertTrue(PresetPrimaryColors.contains(Color(SettingsRepository.DEFAULT_PRIMARY_COLOR)))
    }
}
