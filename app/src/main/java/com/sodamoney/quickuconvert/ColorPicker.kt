package com.sodamoney.quickuconvert

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Tune
import androidx.compose.material3.Button
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Slider
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog
import com.sodamoney.quickuconvert.ui.theme.PresetPrimaryColors
import com.sodamoney.quickuconvert.ui.theme.toHex
import kotlin.math.roundToInt

private val SwatchShape = RoundedCornerShape(6.dp)

// Port of Quick Project Estimator's "Theme Colors" control: a preview swatch, a
// "Custom" button that opens the RGB picker, and a grid of preset swatches.
@Composable
fun PrimaryColorSetting(
    color: Color,
    onColorChange: (Color) -> Unit,
    modifier: Modifier = Modifier
) {
    var pickerOpen by remember { mutableStateOf(false) }
    val isCustom = PresetPrimaryColors.none { it == color }

    Column(modifier = modifier.padding(horizontal = 16.dp, vertical = 8.dp)) {
        Text(
            text = "Primary color",
            style = MaterialTheme.typography.bodyLarge
        )
        Text(
            text = "Headers, selected items and toggles",
            style = MaterialTheme.typography.bodySmall,
            color = MaterialTheme.colorScheme.onSurfaceVariant
        )
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(top = 10.dp, bottom = 12.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            Box(
                modifier = Modifier
                    .size(width = 56.dp, height = 40.dp)
                    .clip(SwatchShape)
                    .background(color)
                    .border(1.dp, MaterialTheme.colorScheme.outlineVariant, SwatchShape)
            )
            Text(
                text = color.toHex(),
                style = MaterialTheme.typography.bodyMedium,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                modifier = Modifier.weight(1f)
            )
            OutlinedButton(
                onClick = { pickerOpen = true },
                shape = RoundedCornerShape(6.dp),
                // Outline the button in the chosen colour when it isn't a preset,
                // as the Estimator does.
                border = if (isCustom) BorderStroke(1.5.dp, color) else ButtonDefaults.outlinedButtonBorder()
            ) {
                Icon(Icons.Default.Tune, contentDescription = null, modifier = Modifier.size(18.dp))
                Text("Custom", modifier = Modifier.padding(start = 8.dp))
            }
        }

        PresetPrimaryColors.chunked(8).forEach { rowColors ->
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(bottom = 8.dp),
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                rowColors.forEach { preset ->
                    val selected = preset == color
                    Box(
                        modifier = Modifier
                            .weight(1f)
                            .aspectRatio(1f)
                            .clip(SwatchShape)
                            .background(preset)
                            .border(
                                width = if (selected) 3.dp else 1.dp,
                                color = if (selected) MaterialTheme.colorScheme.onSurface
                                        else Color.Black.copy(alpha = 0.2f),
                                shape = SwatchShape
                            )
                            .clickable { onColorChange(preset) }
                    )
                }
            }
        }
    }

    if (pickerOpen) {
        ColorPickerDialog(
            initial = color,
            onApply = {
                onColorChange(it)
                pickerOpen = false
            },
            onDismiss = { pickerOpen = false }
        )
    }
}

// Port of the Estimator's RGB "Pick a Color" modal: preview, three gradient
// sliders each paired with a 0-255 number box, hex readout and Apply.
@Composable
private fun ColorPickerDialog(
    initial: Color,
    onApply: (Color) -> Unit,
    onDismiss: () -> Unit
) {
    var r by remember { mutableIntStateOf((initial.red * 255f).roundToInt()) }
    var g by remember { mutableIntStateOf((initial.green * 255f).roundToInt()) }
    var b by remember { mutableIntStateOf((initial.blue * 255f).roundToInt()) }
    val current = Color(r / 255f, g / 255f, b / 255f)

    Dialog(onDismissRequest = onDismiss) {
        Surface(
            modifier = Modifier.fillMaxWidth(),
            shape = RoundedCornerShape(8.dp),
            color = MaterialTheme.colorScheme.surfaceContainerHigh,
            shadowElevation = 12.dp
        ) {
            Column {
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .background(MaterialTheme.colorScheme.surfaceContainerHighest)
                        .padding(start = 16.dp, end = 4.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text(
                        text = "Pick a Color",
                        style = MaterialTheme.typography.titleMedium,
                        fontWeight = FontWeight.Bold,
                        modifier = Modifier.weight(1f)
                    )
                    IconButton(onClick = onDismiss) {
                        Icon(Icons.Default.Close, contentDescription = "Close")
                    }
                }
                Column(modifier = Modifier.padding(16.dp)) {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(40.dp)
                            .clip(SwatchShape)
                            .background(current)
                            .border(1.dp, MaterialTheme.colorScheme.outlineVariant, SwatchShape)
                    )
                    Spacer(Modifier.height(12.dp))
                    ChannelRow("Red", Color(0xFFC0392B), r, Color(0, g, b), Color(255, g, b)) { r = it }
                    ChannelRow("Green", Color(0xFF27AE60), g, Color(r, 0, b), Color(r, 255, b)) { g = it }
                    ChannelRow("Blue", Color(0xFF2980B9), b, Color(r, g, 0), Color(r, g, 255)) { b = it }
                    Text(
                        text = current.toHex(),
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        textAlign = TextAlign.Center,
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(vertical = 8.dp)
                    )
                    Button(
                        onClick = { onApply(current) },
                        shape = RoundedCornerShape(6.dp),
                        colors = ButtonDefaults.buttonColors(
                            containerColor = MaterialTheme.colorScheme.secondaryContainer,
                            contentColor = MaterialTheme.colorScheme.onSecondaryContainer
                        ),
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Text("Apply")
                    }
                }
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun ChannelRow(
    label: String,
    labelColor: Color,
    value: Int,
    from: Color,
    to: Color,
    onChange: (Int) -> Unit
) {
    Column(modifier = Modifier.padding(bottom = 4.dp)) {
        Text(
            text = label,
            style = MaterialTheme.typography.labelLarge,
            fontWeight = FontWeight.SemiBold,
            color = labelColor
        )
        Row(
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            Slider(
                value = value.toFloat(),
                onValueChange = { onChange(it.roundToInt()) },
                valueRange = 0f..255f,
                modifier = Modifier.weight(1f),
                // Gradient track showing what dragging does to this channel, with a
                // square white thumb, like the Estimator's .color-range.
                track = {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(18.dp)
                            .clip(RoundedCornerShape(6.dp))
                            .background(Brush.horizontalGradient(listOf(from, to)))
                            .border(1.dp, Color.Black.copy(alpha = 0.15f), RoundedCornerShape(6.dp))
                    )
                },
                thumb = {
                    Box(
                        modifier = Modifier
                            .size(24.dp)
                            .shadow(3.dp, RoundedCornerShape(6.dp))
                            .clip(RoundedCornerShape(6.dp))
                            .background(Color.White)
                            .border(2.dp, Color.Black.copy(alpha = 0.25f), RoundedCornerShape(6.dp))
                    )
                }
            )
            ChannelNumberBox(value = value, onChange = onChange)
        }
    }
}

@Composable
private fun ChannelNumberBox(value: Int, onChange: (Int) -> Unit) {
    var text by remember { mutableStateOf(value.toString()) }
    // Follow the slider, but leave a half-typed/empty box alone.
    LaunchedEffect(value) {
        if (text.isNotEmpty() && text.toIntOrNull() != value) text = value.toString()
    }
    val borderColor = MaterialTheme.colorScheme.outline
    BasicTextField(
        value = text,
        onValueChange = { raw ->
            val digits = raw.filter { it.isDigit() }.take(3)
            text = digits
            digits.toIntOrNull()?.let { onChange(it.coerceIn(0, 255)) }
        },
        singleLine = true,
        keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
        textStyle = TextStyle(
            color = MaterialTheme.colorScheme.onSurface,
            fontSize = MaterialTheme.typography.bodyLarge.fontSize,
            textAlign = TextAlign.Center
        ),
        cursorBrush = Brush.verticalGradient(
            listOf(MaterialTheme.colorScheme.primary, MaterialTheme.colorScheme.primary)
        ),
        decorationBox = { inner ->
            Box(
                modifier = Modifier
                    .width(60.dp)
                    .height(36.dp)
                    .clip(RoundedCornerShape(4.dp))
                    .background(MaterialTheme.colorScheme.surfaceVariant)
                    .border(1.dp, borderColor, RoundedCornerShape(4.dp)),
                contentAlignment = Alignment.Center
            ) { inner() }
        },
        modifier = Modifier.width(60.dp)
    )
}
