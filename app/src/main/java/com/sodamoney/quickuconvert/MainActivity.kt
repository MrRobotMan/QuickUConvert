package com.sodamoney.quickuconvert

import android.content.ClipData
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.clickable
import kotlin.math.roundToInt
import androidx.compose.ui.window.PopupProperties
import androidx.compose.ui.window.Popup
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.platform.LocalWindowInfo
import androidx.compose.ui.layout.positionInWindow
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.IntrinsicSize
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.input.TextFieldLineLimits
import androidx.compose.foundation.text.input.TextFieldState
import androidx.compose.foundation.text.input.clearText
import androidx.compose.foundation.text.input.rememberTextFieldState
import androidx.compose.foundation.text.input.setTextAndPlaceCursorAtEnd
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.consumeWindowInsets
import androidx.compose.foundation.layout.exclude
import androidx.compose.foundation.layout.ime
import androidx.compose.foundation.layout.imePadding
import androidx.compose.foundation.layout.isImeVisible
import androidx.compose.foundation.layout.safeDrawing
import androidx.compose.foundation.relocation.BringIntoViewRequester
import androidx.compose.foundation.relocation.bringIntoViewRequester
import androidx.compose.material.icons.filled.Check
import androidx.compose.material.icons.filled.ContentCopy
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.QuestionMark
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LocalTextStyle
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.PlainTooltip
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TooltipAnchorPosition
import androidx.compose.material3.TooltipBox
import androidx.compose.material3.TooltipDefaults
import androidx.compose.material3.rememberTooltipState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.ClipEntry
import androidx.compose.ui.platform.LocalClipboard
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.unit.dp
import com.sodamoney.quickuconvert.ui.theme.QuickUConvertTheme
import kotlinx.coroutines.delay
import kotlin.enums.EnumEntries
import kotlin.time.Duration.Companion.milliseconds
import kotlinx.coroutines.launch
import java.math.BigDecimal


const val APP_NAME = "Quick UConvert"
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            Convert()
        }
    }
}

@Composable
fun Convert() {
    val context = LocalContext.current
    val repo = remember {
        SettingsRepository(
            context.getSharedPreferences(SettingsRepository.PREFS_NAME, Context.MODE_PRIVATE)
        )
    }
    var themeMode by remember { mutableStateOf(repo.themeMode) }
    var primaryColor by remember { mutableStateOf(Color(repo.primaryColorArgb)) }
    var settingsOpen by remember { mutableStateOf(false) }
    var showIntro by remember { mutableStateOf(!repo.hasSeenIntro) }
    var category by rememberSaveable { mutableStateOf(repo.lastCategory) }

    val maxCount = AllUnits.values.maxOf { it.size }
    val states = Array(maxCount) { rememberTextFieldState("") }

    LaunchedEffect(Unit) {
        resetValues(states, repo.visibleUnits(category))
    }

    val closeSettings = {
        resetValues(states, repo.visibleUnits(category))
        settingsOpen = false
    }

    QuickUConvertTheme(themeMode = themeMode, primaryColor = primaryColor) {
        BackHandler(enabled = settingsOpen, onBack = closeSettings)
        if (settingsOpen) {
            SettingsScreen(
                repo = repo,
                initialCategory = category,
                onThemeChange = { themeMode = it },
                primaryColor = primaryColor,
                onPrimaryColorChange = {
                    primaryColor = it
                    repo.primaryColorArgb = it.toArgb()
                },
                onBack = closeSettings
            )
        } else {
            MainContent(
                repo = repo,
                category = category,
                states = states,
                onCategoryChange = { newCat ->
                    resetValues(states, repo.visibleUnits(newCat))
                    category = newCat
                    repo.lastCategory = newCat
                },
                onSettingsClick = { settingsOpen = true }
            )
        }
        if (showIntro) {
            IntroDialog(onDismiss = {
                repo.hasSeenIntro = true
                showIntro = false
            })
        }
    }
}

@Composable
fun MainContent(
    repo: SettingsRepository,
    category: Category,
    states: Array<TextFieldState>,
    onCategoryChange: (Category) -> Unit,
    onSettingsClick: () -> Unit
) {
    val snackbarHostState = remember { SnackbarHostState() }
    Scaffold(
        modifier = Modifier.fillMaxSize(),
        contentWindowInsets = WindowInsets.safeDrawing.exclude(WindowInsets.ime),
        snackbarHost = { SnackbarHost(snackbarHostState) }
    ) { innerPadding ->
        val visibleItems = repo.visibleUnits(category)
        var fromUnit by remember { mutableStateOf(AllUnits[category]!![0]) }

        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .consumeWindowInsets(innerPadding)
                .padding(horizontal = 16.dp)
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text(
                    text = APP_NAME,
                    style = MaterialTheme.typography.headlineMedium,
                    fontWeight = FontWeight.Bold,
                    modifier = Modifier.padding(vertical = 12.dp)
                )
                IconButton(onClick = onSettingsClick) {
                    Icon(
                        imageVector = Icons.Default.Settings,
                        contentDescription = "Settings"
                    )
                }
            }
            CategorySelect(
                categories = Category.entries,
                cur = category,
                onChange = {
                    onCategoryChange(it)
                    fromUnit = AllUnits[it]!![0]
                           }
            )
            Spacer(modifier = Modifier.size(12.dp))
            ConvertItem(
                items = visibleItems,
                states = states,
                fromUnit = fromUnit,
                snackbarHostState = snackbarHostState,
                modifier = Modifier
                    .fillMaxWidth()
                    .weight(1f)
            )
        }
    }
}

@Composable
fun ConvertItem(
    items: Array<out Units>,
    states: Array<TextFieldState>,
    fromUnit: Units,
    snackbarHostState: SnackbarHostState,
    modifier: Modifier = Modifier
) {
    var inputValue by remember { mutableStateOf(BigDecimal.ONE) }
    var fromUnit by remember(fromUnit) { mutableStateOf(fromUnit) }
    BoxWithConstraints(modifier = modifier) {
        val targetCardWidth = 150.dp
        val columns = ((maxWidth + 10.dp) / (targetCardWidth + 10.dp)).toInt().coerceAtLeast(2)
        Column(
            modifier = Modifier.verticalScroll(rememberScrollState()).imePadding(),
            verticalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            (items.indices step columns).forEach { i ->
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(10.dp)
                ) {
                    for (j in 0 until columns) {
                        val idx = i + j
                        if (idx < items.size) {
                            UnitCard(
                                state = states[idx],
                                symbol = items[idx],
                                onUpdate = {
                                    val parsed = parseUserInput(states[idx].text.toString())
                                    when {
                                        parsed == null -> "Unparsable value, reverting"
                                        items[idx].category == Category.TEMPERATURE && items[idx].standardize(parsed) < BigDecimal.ZERO ->
                                            "Andrew, temperatures can't go below absolute zero without breaking the universe!"
                                        else -> {
                                            updateValues(idx, parsed, items, states)
                                            fromUnit = items[idx]
                                            inputValue = parsed
                                            null
                                        }
                                    }
                                           },
                                snackbarHostState = snackbarHostState,
                                modifier = Modifier.weight(1f)
                            )
                        } else {
                            Spacer(modifier = Modifier.weight(1f))
                        }
                    }
                }
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class, ExperimentalLayoutApi::class)
@Composable
fun UnitCard(
    state: TextFieldState,
    symbol: Units,
    onUpdate: () -> String?,
    snackbarHostState: SnackbarHostState,
    modifier: Modifier = Modifier
) {
    val focusRequester = remember { FocusRequester() }
    val clipboardManager = LocalClipboard.current
    val keyboardController = LocalSoftwareKeyboardController.current
    var copied by remember { mutableStateOf(false) }
    var isFocused by remember { mutableStateOf(false) }
    var savedText by remember { mutableStateOf("") }
    val scope = rememberCoroutineScope()
    val tooltipState = rememberTooltipState()
    val primaryColor = MaterialTheme.colorScheme.primary
    val textMeasurer = rememberTextMeasurer()
    val textStyle = LocalTextStyle.current
    var width by remember {mutableIntStateOf(0)}
    var height by remember {mutableIntStateOf(0)}
    val bringIntoViewRequester = remember { BringIntoViewRequester() }
    val imeVisible = WindowInsets.isImeVisible
    val imeInsets = WindowInsets.ime
    val density = LocalDensity.current
    val focusManager = LocalFocusManager.current

    LaunchedEffect(copied) {
        if (copied) {
            delay(1500.milliseconds)
            copied = false
        }
    }

    LaunchedEffect(isFocused, imeVisible) {
        if (isFocused && imeVisible) {
            delay(100.milliseconds)
            val imeBottomPx = imeInsets.getBottom(density)
            bringIntoViewRequester.bringIntoView(
                Rect(left=0f, top=0f, right=width.toFloat(), bottom = (height + imeBottomPx).toFloat())
            )
        }
    }

    LaunchedEffect(imeVisible) {
        if (!imeVisible && isFocused) {
            focusManager.clearFocus()
        }
    }

    Card(
        modifier = modifier.shadow(
            elevation = if (isFocused) 6.dp else 3.dp,
            shape = RoundedCornerShape(6.dp),
            ambientColor = if (isFocused) primaryColor.copy(alpha = 0.5f) else Color.Black,
            spotColor = if (isFocused) primaryColor.copy(alpha = 0.9f) else Color.Black
        ),
        shape = RoundedCornerShape(6.dp),
        elevation = CardDefaults.cardElevation(defaultElevation = 0.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceContainerHigh)
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(start = 8.dp, end = 4.dp, top = 3.dp, bottom = 3.dp)
                .onSizeChanged {height = it.height}
            ,
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            BasicTextField(
                state = state,
                keyboardOptions = KeyboardOptions.Default.copy(
                    keyboardType = KeyboardType.Number,
                    imeAction = ImeAction.Done
                ),
                onKeyboardAction = {
                    val error = onUpdate()
                    if (error != null) {
                        state.setTextAndPlaceCursorAtEnd(savedText)
                        scope.launch {
                            snackbarHostState.currentSnackbarData?.dismiss()
                            snackbarHostState.showSnackbar(error)
                        }
                    }
                    keyboardController?.hide()
                },
                outputTransformation = AdaptiveOutputTransformation(availableWidth = width, textMeasurer = textMeasurer, textStyle = textStyle),
                inputTransformation = GroupingsInputTransformation(
                    onBadPaste = {
                        scope.launch {
                            snackbarHostState.currentSnackbarData?.dismiss()
                            snackbarHostState.showSnackbar("Cannot parse $it. Reverting...")
                        }
                    }
                ),
                lineLimits = TextFieldLineLimits.SingleLine,
                textStyle = MaterialTheme.typography.titleMedium.copy(
                    color = MaterialTheme.colorScheme.onSurface
                ),
                modifier = Modifier
                    .weight(1f)
                    .focusRequester(focusRequester)
                    .onSizeChanged {
                        width = it.width
                    }
                    .bringIntoViewRequester(bringIntoViewRequester)
                    .onFocusChanged { focusState ->
                        val gaining = !isFocused && focusState.isFocused
                        val losing = isFocused && !focusState.isFocused
                        isFocused = focusState.isFocused
                        when {
                            gaining -> {
                                savedText = state.text.toString()
                                state.clearText()
                            }

                            losing -> if (state.text.isEmpty()) {
                                state.setTextAndPlaceCursorAtEnd(savedText)
                            } else {
                                val error = onUpdate()
                                if (error != null) {
                                    state.setTextAndPlaceCursorAtEnd(savedText)
                                    scope.launch {
                                        snackbarHostState.currentSnackbarData?.dismiss()
                                        snackbarHostState.showSnackbar(error)
                                    }
                                }
                            }
                        }
                    }
            )
            Column(
                horizontalAlignment = Alignment.End,
                verticalArrangement = Arrangement.Center
            ) {
                TooltipBox(
                    positionProvider = TooltipDefaults.rememberTooltipPositionProvider(
                        TooltipAnchorPosition.Above),
                    tooltip = {
                         PlainTooltip {Text(symbol.name) }
                    },
                    state = tooltipState,
                    enableUserInput = false
                ) {
                    Text(
                        text = symbol.symbol,
                        style = MaterialTheme.typography.labelLarge,
                        fontWeight = FontWeight.Bold,
                        color = MaterialTheme.colorScheme.primary,
                        modifier = Modifier.clickable {
                            if (tooltipState.isVisible) {
                                tooltipState.dismiss()
                            } else {
                                scope.launch { tooltipState.show() }
                            }
                        }
                    )
                }
                IconButton(
                    onClick = {
                        scope.launch {
                            clipboardManager.setClipEntry(
                                ClipEntry(
                                        ClipData.newPlainText("converted", state.text)
                                ))
                        }
                        copied = true
                    },
                    modifier = Modifier
                        .size(28.dp)
                        .padding(start = 12.dp)
                ) {
                    Icon(
                        imageVector = if (copied) Icons.Default.Check else Icons.Default.ContentCopy,
                        contentDescription = if (copied) "Copied" else "Copy",
                        modifier = Modifier.size(16.dp),
                        tint = if (copied) Color(0xFF2E7D32) else MaterialTheme.colorScheme.primary.copy(alpha = 0.7f)
                    )
                }
            }
        }
    }
}

@Composable
fun CategorySelect(
    categories: EnumEntries<Category>,
    cur: Category,
    onChange: (Category) -> Unit,
) {
    var expanded by remember { mutableStateOf(false) }
    val arrowRotation by animateFloatAsState(
        targetValue = if (expanded) 180f else 0f,
        label = "arrow"
    )
    var anchorWidth by remember { mutableIntStateOf(0) }
    var anchorHeight by remember { mutableIntStateOf(0) }
    var anchorBottomInWindow by remember { mutableIntStateOf(0) }
    val windowHeight = LocalWindowInfo.current.containerSize.height

    Surface(
        modifier = Modifier.fillMaxWidth(),
        // Square off the bottom corners while open so the menu sits flush
        // against the bar instead of leaving a notch.
        shape = if (expanded) RoundedCornerShape(topStart = 6.dp, topEnd = 6.dp)
                else RoundedCornerShape(6.dp),
        color = MaterialTheme.colorScheme.secondaryContainer,
        tonalElevation = 0.dp,
        shadowElevation = 4.dp
    ) {
        Box(
            modifier = Modifier
                .onSizeChanged {
                    anchorWidth = it.width
                    anchorHeight = it.height
                }
                .onGloballyPositioned {
                    anchorBottomInWindow = (it.positionInWindow().y + it.size.height).roundToInt()
                }
        ) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .clickable { expanded = true }
                    .padding(start = 16.dp, end = 8.dp, top = 6.dp, bottom = 6.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text(
                    text = cur.format(),
                    style = MaterialTheme.typography.titleLarge,
                    fontWeight = FontWeight.SemiBold,
                    modifier = Modifier.weight(1f)
                )
                Icon(
                    imageVector = Icons.Default.KeyboardArrowDown,
                    contentDescription = null,
                    tint = MaterialTheme.colorScheme.onSecondaryContainer,
                    modifier = Modifier
                        .size(36.dp)
                        .rotate(arrowRotation)
                )
            }
            if (expanded) {
                CategoryMenu(
                    categories = categories,
                    cur = cur,
                    anchorWidthPx = anchorWidth,
                    anchorHeightPx = anchorHeight,
                    // Space left below the bar (minus a little breathing room) so a
                    // tall menu scrolls instead of being pushed up over the header.
                    maxHeightPx = windowHeight - anchorBottomInWindow,
                    onChange = onChange,
                    onDismiss = { expanded = false }
                )
            }
        }
    }
}

// Hand-rolled instead of Material's DropdownMenu: that menu is placed by the
// platform (it slides up over the header when it doesn't fit) and its popup
// window clips the surface shadow. Here the popup is pinned to the bottom edge
// of the bar at exactly the bar's width, and carries transparent padding so the
// shadow has room to draw.
@Composable
private fun CategoryMenu(
    categories: EnumEntries<Category>,
    cur: Category,
    anchorWidthPx: Int,
    anchorHeightPx: Int,
    maxHeightPx: Int,
    onChange: (Category) -> Unit,
    onDismiss: () -> Unit
) {
    val density = LocalDensity.current
    val shadowRoom = 16.dp
    val shadowRoomPx = with(density) { shadowRoom.roundToPx() }
    val maxMenuHeight = with(density) { (maxHeightPx - shadowRoomPx * 2).toDp() }

    Popup(
        alignment = Alignment.TopStart,
        offset = IntOffset(-shadowRoomPx, anchorHeightPx - shadowRoomPx),
        onDismissRequest = onDismiss,
        properties = PopupProperties(focusable = true)
    ) {
        Box(modifier = Modifier.padding(shadowRoom)) {
            // One step lighter than the unit cards, with a hairline border and
            // a deep shadow, like the Estimator's .qpe-select-menu.
            Surface(
                modifier = Modifier.width(with(density) { anchorWidthPx.toDp() }),
                shape = RoundedCornerShape(bottomStart = 6.dp, bottomEnd = 6.dp),
                color = MaterialTheme.colorScheme.surfaceContainerHighest,
                tonalElevation = 0.dp,
                shadowElevation = 12.dp,
                border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
            ) {
                Column(
                    modifier = Modifier
                        .heightIn(max = maxMenuHeight)
                        .verticalScroll(rememberScrollState())
                        .padding(2.dp)
                ) {
                    categories.chunked(2).forEach { pair ->
                        Row(modifier = Modifier
                            .fillMaxWidth()
                            .height(IntrinsicSize.Min)
                        ) {
                            pair.forEach { cat ->
                                val isSelected = cat == cur
                                // Selected item is a solid brand-blue chip with white text,
                                // like the Estimator's .qpe-select-opt.active.
                                Row(
                                    modifier = Modifier
                                        .weight(1f)
                                        .fillMaxHeight()
                                        .heightIn(min = 38.dp)
                                        .padding(1.dp)
                                        .clip(RoundedCornerShape(4.dp))
                                        .background(
                                            if (isSelected) MaterialTheme.colorScheme.secondaryContainer
                                            else Color.Transparent
                                        )
                                        .clickable {
                                            if (!isSelected) onChange(cat)
                                            onDismiss()
                                        }
                                        .padding(horizontal = 10.dp, vertical = 4.dp),
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    Text(
                                        text = cat.format(),
                                        style = MaterialTheme.typography.bodyLarge,
                                        fontWeight = if (isSelected) FontWeight.SemiBold else FontWeight.Normal,
                                        color = if (isSelected) MaterialTheme.colorScheme.onSecondaryContainer
                                                else MaterialTheme.colorScheme.onSurface,
                                        modifier = Modifier.weight(1f)
                                    )
                                    if (isSelected) {
                                        Icon(
                                            imageVector = Icons.Default.Check,
                                            contentDescription = null,
                                            tint = MaterialTheme.colorScheme.onSecondaryContainer,
                                            modifier = Modifier.size(18.dp)
                                        )
                                    }
                                }
                            }
                            if (pair.size == 1) Spacer(modifier = Modifier.weight(1f))
                        }
                    }
                }
            }
        }
    }
}

@Composable
fun IntroDialog(onDismiss: () -> Unit) {
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Welcome to $APP_NAME") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                IntroTip(
                    icon = Icons.Default.Edit,
                    text = "Tap any unit box and type a number — all other units update instantly."
                )
                IntroTip(
                    icon = Icons.Default.ContentCopy,
                    text = "The copy icon on each card puts that value on your clipboard."
                )
                IntroTip(
                    icon = Icons.Default.QuestionMark,
                    text = "Tap any unit to see its full name."
                )
                IntroTip(
                    icon = Icons.Default.Settings,
                    text = "Open Settings to choose a theme or reorder and show/hide units."
                )
            }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) {
                Text("Got it")
            }
        }
    )
}

@Composable
private fun IntroTip(icon: ImageVector, text: String) {
    Row(
        horizontalArrangement = Arrangement.spacedBy(12.dp),
        verticalAlignment = Alignment.Top
    ) {
        Icon(
            imageVector = icon,
            contentDescription = null,
            tint = MaterialTheme.colorScheme.primary,
            modifier = Modifier
                .size(20.dp)
                .padding(top = 2.dp)
        )
        Text(text = text, style = MaterialTheme.typography.bodyMedium)
    }
}
