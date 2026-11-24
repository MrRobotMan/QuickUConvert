package com.sodamoney.quickuconvert

import android.content.Intent
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.foundation.selection.toggleable
import androidx.compose.ui.semantics.Role
import androidx.compose.foundation.background
import androidx.compose.foundation.gestures.Orientation
import androidx.compose.foundation.gestures.detectDragGesturesAfterLongPress
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.draggable
import androidx.compose.foundation.gestures.rememberDraggableState
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.DarkMode
import androidx.compose.material.icons.filled.DragHandle
import androidx.compose.material.icons.filled.Feedback
import androidx.compose.material.icons.filled.LightMode
import androidx.compose.material.icons.filled.Refresh
import androidx.compose.material.icons.filled.SettingsBrightness
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalViewConfiguration
import androidx.compose.ui.platform.ViewConfiguration
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.zIndex
import kotlinx.coroutines.launch
import kotlin.math.roundToInt
import androidx.core.net.toUri

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun SettingsScreen(
    repo: SettingsRepository,
    initialCategory: Category,
    onThemeChange: (ThemeMode) -> Unit = {},
    primaryColor: Color,
    onPrimaryColorChange: (Color) -> Unit,
    onBack: () -> Unit
) {
    var themeMode by remember { mutableStateOf(repo.themeMode) }
    var selectedCategory by remember { mutableStateOf(initialCategory) }
    var unitPrefs by remember(selectedCategory) { mutableStateOf(repo.getUnitPrefs(selectedCategory)) }
    var catPrefs by remember { mutableStateOf(repo.getCatPrefs()) }
    var resetConfirmCategory by remember { mutableStateOf<Category?>(null) }
    val context = LocalContext.current

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text("Settings", fontWeight = FontWeight.Bold) },
                navigationIcon = {
                    IconButton(onClick = onBack) {
                        Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back")
                    }
                },
                modifier = Modifier.shadow(4.dp),
                colors = TopAppBarDefaults.topAppBarColors(
                    containerColor = MaterialTheme.colorScheme.secondaryContainer,
                    titleContentColor = MaterialTheme.colorScheme.onSecondaryContainer,
                    navigationIconContentColor = MaterialTheme.colorScheme.onSecondaryContainer
                )
            )
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .verticalScroll(rememberScrollState())
        ) {
            SectionLabel("Theme")

            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp, vertical = 12.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text(
                    text = when (themeMode) {
                        ThemeMode.LIGHT  -> "Light"
                        ThemeMode.SYSTEM -> "System Default"
                        ThemeMode.DARK   -> "Dark"
                    },
                    style = MaterialTheme.typography.bodyLarge,
                    modifier = Modifier.weight(1f)
                )
                ThreePositionSwitch(
                    selected = themeMode,
                    onSelect = { themeMode = it; repo.themeMode = it; onThemeChange(it) }
                )
            }

            PrimaryColorSetting(
                color = primaryColor,
                onColorChange = onPrimaryColorChange
            )

            HorizontalDivider(modifier = Modifier.padding(vertical = 12.dp))

            SectionLabel("Unit visibility & order")

            Box(modifier = Modifier.padding(horizontal = 16.dp, vertical = 4.dp)) {
                CategorySelect(
                    categories = Category.entries,
                    cur = selectedCategory,
                    onChange = { cat ->
                        selectedCategory = cat
                        unitPrefs = repo.getUnitPrefs(cat)
                    }
                )
            }

            ReorderableUnitList(
                units = unitPrefs,
                onReorder = { from, to ->
                    val list = unitPrefs.toMutableList().also { it.add(to, it.removeAt(from)) }
                    unitPrefs = list
                    repo.saveUnitPrefs(selectedCategory, list, catPrefs)
                },
                onToggle = { idx, visible ->
                    val list = unitPrefs.toMutableList().also { it[idx] = it[idx].copy(visible = visible) }
                    unitPrefs = list
                    repo.saveUnitPrefs(selectedCategory, list, catPrefs)
                }
            )

            Box(modifier = Modifier.padding(horizontal = 16.dp, vertical = 4.dp)) {
                OutlinedButton(
                    onClick = { resetConfirmCategory = selectedCategory },
                    shape = RoundedCornerShape(6.dp)
                ) {
                    Icon(
                        imageVector = Icons.Default.Refresh,
                        contentDescription = null,
                        modifier = Modifier.size(20.dp)
                    )
                    Spacer(Modifier.width(8.dp))
                    Text("Reset order")
                }
            }

            HorizontalDivider(modifier = Modifier.padding(vertical = 12.dp))

            SectionLabel("Support")

            // Both buttons open an external ACTION_VIEW intent in the user's
            // browser (Venmo / Google Form); the app itself never touches the
            // network. Same Venmo link as Quick Project Estimator.
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp),
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                OutlinedButton(
                    onClick = {
                        context.startActivity(Intent(Intent.ACTION_VIEW, DONATE_URL.toUri()))
                    },
                    shape = RoundedCornerShape(6.dp),
                    modifier = Modifier.weight(1f)
                ) {
                    Text("🥤 Buy Me a Soda", maxLines = 1)
                }
                OutlinedButton(
                    onClick = {
                        context.startActivity(Intent(Intent.ACTION_VIEW, FEEDBACK_FORM_URL.toUri()))
                    },
                    shape = RoundedCornerShape(6.dp),
                    modifier = Modifier.weight(1f)
                ) {
                    Icon(
                        imageVector = Icons.Default.Feedback,
                        contentDescription = null,
                        modifier = Modifier.size(20.dp)
                    )
                    Spacer(Modifier.width(8.dp))
                    Text("Feedback", maxLines = 1)
                }
            }

            Spacer(Modifier.height(16.dp))
        }
    }

    resetConfirmCategory?.let { cat ->
        val categoryLabel = cat.format()
        AlertDialog(
            onDismissRequest = { resetConfirmCategory = null },
            title = { Text("Reset $categoryLabel order?") },
            text = {
                Text(
                    "This will restore the default unit order for $categoryLabel. " +
                        "Show/hide settings for these units won't change."
                )
            },
            confirmButton = {
                TextButton(onClick = {
                    repo.resetUnitOrder(cat)
                    // resetUnitOrder only clears the saved order, leaving visibility
                    // untouched, so the reset list is derivable from the in-memory
                    // unitPrefs (existing visible flags, reordered to declaration
                    // order) without a fresh SharedPreferences read.
                    val visibility = unitPrefs.associate { it.symbol to it.visible }
                    unitPrefs = (AllUnits[cat] ?: emptyArray()).map {
                        UnitPref(it.symbol, it.name, visibility[it.symbol] ?: true)
                    }
                    resetConfirmCategory = null
                }) {
                    Text("Reset")
                }
            },
            dismissButton = {
                TextButton(onClick = { resetConfirmCategory = null }) {
                    Text("Cancel")
                }
            }
        )
    }
}

private const val DONATE_URL = "https://venmo.com/SodaMoneyPls"

private const val FEEDBACK_FORM_URL =
    "https://docs.google.com/forms/d/e/1FAIpQLSen7yNw3E_autrxvBm0icjCFQH975TyqmW-kVeje6OW75uPgw/viewform?usp=dialog"

@Composable
private fun ThreePositionSwitch(
    selected: ThemeMode,
    onSelect: (ThemeMode) -> Unit,
    modifier: Modifier = Modifier
) {
    val orderedModes = listOf(ThemeMode.LIGHT, ThemeMode.SYSTEM, ThemeMode.DARK)
    val selectedIndex = orderedModes.indexOf(selected)

    val trackWidth = 148.dp
    val trackHeight = 44.dp
    val thumbDiameter = 40.dp
    val padDp = 2.dp

    val density = LocalDensity.current
    val maxOffsetPx = with(density) { (trackWidth - thumbDiameter - padDp * 2).toPx() }
    val padPx = with(density) { padDp.toPx() }

    // Animatable drives snap animations; dragX overrides it while dragging.
    val thumbXAnim = remember { Animatable(selectedIndex * maxOffsetPx / 2f) }
    var isDragging by remember { mutableStateOf(false) }
    var dragX by remember { mutableFloatStateOf(0f) }

    val scope = rememberCoroutineScope()
    // rememberUpdatedState, not a plain val: the drag gesture below runs in a
    // long-lived coroutine that isn't relaunched every recomposition, so a
    // captured `onSelect` reference would go stale if it ever changed. Reading
    // through .value always gets the current lambda. Same pattern is used
    // (and matters more) in ReorderableUnitList below.
    val onSelectUpdated = rememberUpdatedState(onSelect)

    // Display position: direct during drag, animated otherwise.
    val displayX = if (isDragging) dragX else thumbXAnim.value

    val draggableState = rememberDraggableState { delta ->
        dragX = (dragX + delta).coerceIn(0f, maxOffsetPx)
    }

    Box(
        modifier = modifier
            .width(trackWidth)
            .height(trackHeight)
            .clip(RoundedCornerShape(8.dp))
            .background(MaterialTheme.colorScheme.surfaceVariant)
            .draggable(
                state = draggableState,
                orientation = Orientation.Horizontal,
                onDragStarted = { _ ->
                    dragX = thumbXAnim.value
                    isDragging = true
                },
                onDragStopped = { _ ->
                    val snappedIndex = (dragX / maxOffsetPx * 2).roundToInt().coerceIn(0, 2)
                    onSelectUpdated.value(orderedModes[snappedIndex])
                    // Sync animatable to current drag position before handing off.
                    thumbXAnim.snapTo(dragX)
                    isDragging = false
                    thumbXAnim.animateTo(snappedIndex * maxOffsetPx / 2f)
                }
            )
            .pointerInput(Unit) {
                detectTapGestures { offset ->
                    val zone = (offset.x / size.width * 3).toInt().coerceIn(0, 2)
                    onSelectUpdated.value(orderedModes[zone])
                    scope.launch { thumbXAnim.animateTo(zone * maxOffsetPx / 2f) }
                }
            }
    ) {
        // Thumb
        Box(
            modifier = Modifier
                .size(thumbDiameter)
                .offset {
                    IntOffset(
                        x = (displayX + padPx).roundToInt(),
                        y = padPx.roundToInt()
                    )
                }
                .shadow(3.dp, RoundedCornerShape(6.dp))
                .clip(RoundedCornerShape(6.dp))
                .background(MaterialTheme.colorScheme.primaryContainer),
            contentAlignment = Alignment.Center
        ) {
            // Show icon for the zone the thumb is currently over during drag.
            val displayIndex = (displayX / maxOffsetPx * 2).roundToInt().coerceIn(0, 2)
            val icon = when (orderedModes[displayIndex]) {
                ThemeMode.LIGHT  -> Icons.Default.LightMode
                ThemeMode.SYSTEM -> Icons.Default.SettingsBrightness
                ThemeMode.DARK   -> Icons.Default.DarkMode
            }
            Icon(
                imageVector = icon,
                contentDescription = null,
                tint = MaterialTheme.colorScheme.onPrimaryContainer,
                modifier = Modifier.size(20.dp)
            )
        }
    }
}

// Boxy on/off toggle (small-radius track and thumb) replacing Material's pill
// Switch, to match the rest of the theme.
@Composable
private fun BoxSwitch(
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit,
    modifier: Modifier = Modifier
) {
    val trackWidth = 48.dp
    val trackHeight = 26.dp
    val thumbSize = 20.dp
    val pad = 3.dp
    val thumbX by animateDpAsState(
        targetValue = if (checked) trackWidth - thumbSize - pad else pad,
        label = "boxSwitchThumb"
    )
    val trackColor =
        if (checked) MaterialTheme.colorScheme.secondaryContainer
        else MaterialTheme.colorScheme.surfaceVariant
    val thumbColor =
        if (checked) MaterialTheme.colorScheme.onSecondaryContainer
        else MaterialTheme.colorScheme.outline

    Box(
        modifier = modifier
            .size(width = trackWidth, height = trackHeight)
            .shadow(2.dp, RoundedCornerShape(6.dp))
            .clip(RoundedCornerShape(6.dp))
            .background(trackColor)
            .toggleable(
                value = checked,
                role = Role.Switch,
                onValueChange = onCheckedChange
            )
    ) {
        Box(
            modifier = Modifier
                .offset(x = thumbX, y = (trackHeight - thumbSize) / 2)
                .size(thumbSize)
                .clip(RoundedCornerShape(4.dp))
                .background(thumbColor)
        )
    }
}

@Composable
private fun SectionLabel(text: String) {
    Text(
        text = text,
        style = MaterialTheme.typography.labelMedium,
        fontWeight = FontWeight.SemiBold,
        color = MaterialTheme.colorScheme.primary,
        modifier = Modifier.padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 4.dp)
    )
}

// detectDragGesturesAfterLongPress has no duration parameter of its own — it
// waits for LocalViewConfiguration's longPressTimeoutMillis (the system's
// long-press threshold, ~500ms). Delegating everything else to `this` keeps
// this in sync with whatever other ViewConfiguration members the Compose UI
// version adds, instead of having to enumerate them all here.
private fun ViewConfiguration.scaledLongPress(scale: Float): ViewConfiguration =
    object : ViewConfiguration by this {
        override val longPressTimeoutMillis: Long
            get() = (this@scaledLongPress.longPressTimeoutMillis * scale).toLong()
    }

// Drag-to-reorder list for units within a category. Two bugs used to live
// here, both worth knowing about if you're debugging reorder/animation
// issues:
//
// 1. Reorder silently not persisting. onDragEnd read a plain `val targetIdx`
//    computed in the enclosing composable. detectDragGesturesAfterLongPress
//    runs inside `pointerInput(key)`, which only relaunches its coroutine
//    when `key` changes — not on every recomposition. Since the row's key
//    doesn't change mid-drag, onDragEnd's closure kept referencing the
//    *first* composition's targetIdx (always null, since dragging hadn't
//    started yet), so the reorder callback never fired. Fix: wrap the
//    derived values in rememberUpdatedState and read `.value` inside the
//    gesture callbacks (targetIdxState / draggingIdxState below) — State
//    reads are live regardless of which composition the closure was built in.
//
// 2. Glitchy drop animation. Rows were addressed by list position
//    (forEachIndexed with no key()), so once a reorder actually did apply,
//    Compose reused a row's slot for a different unit while its shift
//    animation was still in flight — the label would swap mid-slide. Fixed
//    by wrapping each row in key(unit.symbol) so per-row state (the shift
//    animation) travels with the actual unit, not the index.
@Composable
private fun ReorderableUnitList(
    units: List<UnitPref>,
    onReorder: (from: Int, to: Int) -> Unit,
    onToggle: (index: Int, visible: Boolean) -> Unit
) {
    val rowHeightDp = 56.dp
    val rowHeightPx = with(LocalDensity.current) { rowHeightDp.toPx() }
    val scope = rememberCoroutineScope()

    // Identity of the row being dragged, tracked by symbol (not index) so it
    // stays correct even after the list order changes underneath it.
    var draggingSymbol by remember { mutableStateOf<String?>(null) }
    // Single source of truth for the dragged row's vertical offset, both
    // while actively dragging (snapTo, follows the finger exactly) and while
    // settling into place after drop (animateTo). Using one Animatable for
    // both phases is what makes the drop transition continuous instead of
    // jumping from "raw drag offset" to "0" the instant the list reorders.
    val dragOffset = remember { Animatable(0f) }

    val draggingIdx = draggingSymbol?.let { sym ->
        units.indexOfFirst { it.symbol == sym }.takeIf { it >= 0 }
    }
    val targetIdx = draggingIdx?.let { di ->
        (di + (dragOffset.value / rowHeightPx).roundToInt()).coerceIn(0, units.lastIndex)
    }
    // See bug #1 above: these must be read via .value inside the drag
    // callbacks, not captured as plain locals.
    val targetIdxState = rememberUpdatedState(targetIdx)
    val draggingIdxState = rememberUpdatedState(draggingIdx)

    // Reorder is a settings-screen power-user gesture, not a destructive one
    // (onToggle's Switch handles the accidental-tap-prone action), so a
    // shorter hold before drag starts is worth the small risk of a stray
    // drag — 70% of the system long-press timeout (~30% faster).
    //
    // Must be `remember`ed rather than recomputed every recomposition: this
    // composable recomposes on every pointer-move frame while dragging (it
    // reads dragOffset.value above to drive the row-shift animation), and
    // pointerInput's gesture-detection coroutine reads LocalViewConfiguration
    // live via CompositionLocalConsumerModifierNode — providing a *new*
    // instance each frame re-triggers that read mid-gesture. That's exactly
    // what caused the long-press to flash and immediately cancel instead of
    // picking up: the ambient value changed right as onDragStart fired.
    val baseViewConfig = LocalViewConfiguration.current
    val reorderViewConfig = remember(baseViewConfig) { baseViewConfig.scaledLongPress(0.7f) }
    CompositionLocalProvider(LocalViewConfiguration provides reorderViewConfig) {
        Column(verticalArrangement = Arrangement.spacedBy(0.dp)) {
            units.forEachIndexed { idx, unit ->
                key(unit.symbol) {
                    val lifted = unit.symbol == draggingSymbol
                    // Preview shift for rows *other* than the one being dragged:
                    // nudge them up/down by one row height to open a gap at the
                    // current drop target, purely visual — the actual list order
                    // (`units`) doesn't change until onDragEnd calls onReorder.
                    val shiftTarget = when {
                        targetIdx == null || draggingIdx == null -> 0f
                        else -> {
                            when {
                                draggingIdx < targetIdx && idx in (draggingIdx + 1)..targetIdx -> -rowHeightPx
                                draggingIdx > targetIdx && idx in targetIdx until draggingIdx ->  rowHeightPx
                                else -> 0f
                            }
                        }
                    }
                    val animShift by animateFloatAsState(targetValue = shiftTarget, label = "shift")
                    val elevation by animateFloatAsState(targetValue = if (lifted) 8f else 0f, label = "elevation")

                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(rowHeightDp)
                            .zIndex(if (lifted) 1f else 0f)
                            .graphicsLayer {
                                translationY = if (lifted) dragOffset.value else animShift
                                shadowElevation = elevation
                            }
                            .background(
                                if (lifted) MaterialTheme.colorScheme.surfaceContainerHighest
                                else MaterialTheme.colorScheme.surface
                            )
                            .padding(horizontal = 16.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Icon(
                            imageVector = Icons.Default.DragHandle,
                            contentDescription = "Drag to reorder",
                            tint = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier
                                .size(24.dp)
                                .pointerInput(unit.symbol) {
                                    detectDragGesturesAfterLongPress(
                                        onDragStart = {
                                            draggingSymbol = unit.symbol
                                            scope.launch { dragOffset.snapTo(0f) }
                                        },
                                        onDrag = { change, delta ->
                                            change.consume()
                                            scope.launch { dragOffset.snapTo(dragOffset.value + delta.y) }
                                        },
                                        onDragEnd = {
                                            val ti = targetIdxState.value
                                            val di = draggingIdxState.value
                                            scope.launch {
                                                if (ti != null && di != null && ti != di) {
                                                    // onReorder mutates `units`, so this row's rest
                                                    // position (idx * rowHeight, via `lifted`/animShift
                                                    // once draggingSymbol clears) jumps by (ti - di)
                                                    // rows immediately on the next recomposition.
                                                    // Subtract that same delta from dragOffset first so
                                                    // the finger-relative position stays visually
                                                    // unchanged, then animateTo(0f) eases from there —
                                                    // otherwise the row would teleport before settling.
                                                    onReorder(di, ti)
                                                    dragOffset.snapTo(dragOffset.value - (ti - di) * rowHeightPx)
                                                }
                                                dragOffset.animateTo(0f)
                                                draggingSymbol = null
                                            }
                                        },
                                        onDragCancel = {
                                            scope.launch {
                                                dragOffset.animateTo(0f)
                                                draggingSymbol = null
                                            }
                                        }
                                    )
                                }
                        )
                        Spacer(Modifier.width(16.dp))
                        Text(
                            text = "${unit.name} (${unit.symbol})",
                            style = MaterialTheme.typography.bodyLarge,
                            fontWeight = FontWeight.Medium,
                            modifier = Modifier.weight(1f)
                        )
                        BoxSwitch(
                            checked = unit.visible,
                            onCheckedChange = { onToggle(idx, it) }
                        )
                    }
                }
            }
        }
    }
}
