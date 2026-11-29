import SwiftUI

private let donateURL = URL(string: "https://venmo.com/SodaMoneyPls")!
private let feedbackFormURL = URL(string: "https://docs.google.com/forms/d/e/1FAIpQLSen7yNw3E_autrxvBm0icjCFQH975TyqmW-kVeje6OW75uPgw/viewform?usp=dialog")!

/// Settings screen: theme, primary color, per-category unit visibility &
/// order, and support links. Ported from SettingsScreen.kt.
struct SettingsView: View {
    @ObservedObject var settings: SettingsStore
    let onThemeChange: (ThemeMode) -> Void
    let primaryColor: Color
    let onPrimaryColorChange: (Color) -> Void
    /// Called when leaving, so the main screen re-derives its values from
    /// (possibly changed) visibility/order — mirrors `closeSettings` in
    /// MainActivity.kt's `Convert()`.
    let onBack: () -> Void

    @State private var selectedCategory: Category
    @State private var unitPrefs: [UnitPref]
    @State private var catPrefs: [CatPref]
    @State private var resetConfirmCategory: Category?
    @Environment(\.appColors) private var colors

    init(settings: SettingsStore, onThemeChange: @escaping (ThemeMode) -> Void, primaryColor: Color, onPrimaryColorChange: @escaping (Color) -> Void, onBack: @escaping () -> Void) {
        self.settings = settings
        self.onThemeChange = onThemeChange
        self.primaryColor = primaryColor
        self.onPrimaryColorChange = onPrimaryColorChange
        self.onBack = onBack
        _selectedCategory = State(initialValue: settings.lastCategory)
        _unitPrefs = State(initialValue: settings.getUnitPrefs(for: settings.lastCategory))
        _catPrefs = State(initialValue: settings.getCatPrefs())
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    sectionLabel("Theme")
                    themeRow
                    PrimaryColorPickerView(color: primaryColor, onColorChange: onPrimaryColorChange)

                    Divider().padding(.vertical, 12)

                    sectionLabel("Unit visibility & order")
                    CategoryPickerView(categories: Category.allCases, current: selectedCategory) { category in
                        selectedCategory = category
                        unitPrefs = settings.getUnitPrefs(for: category)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 4)

                    UnitReorderListView(
                        unitPrefs: $unitPrefs,
                        onToggle: { index, visible in
                            unitPrefs[index].visible = visible
                            settings.saveUnitPrefs(for: selectedCategory, unitPrefs: unitPrefs, catPrefs: catPrefs)
                        },
                        onReorder: { source, destination in
                            unitPrefs.move(fromOffsets: source, toOffset: destination)
                            settings.saveUnitPrefs(for: selectedCategory, unitPrefs: unitPrefs, catPrefs: catPrefs)
                        }
                    )

                    Button {
                        resetConfirmCategory = selectedCategory
                    } label: {
                        Label("Reset order", systemImage: "arrow.clockwise")
                    }
                    .buttonStyle(.bordered)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 4)

                    Divider().padding(.vertical, 12)

                    sectionLabel("Support")
                    HStack(spacing: 8) {
                        Link(destination: donateURL) {
                            Text("🥤 Buy Me a Soda").lineLimit(1).frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                        Link(destination: feedbackFormURL) {
                            Label("Feedback", systemImage: "exclamationmark.bubble").lineLimit(1).frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                    }
                    .padding(.horizontal, 16)

                    Spacer(minLength: 16)
                }
                .padding(.top, 8)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        onBack()
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                }
            }
            .toolbarBackground(colors.secondaryContainer, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        .alert(
            "Reset \(resetConfirmCategory?.displayName ?? "") order?",
            isPresented: Binding(get: { resetConfirmCategory != nil }, set: { if !$0 { resetConfirmCategory = nil } })
        ) {
            Button("Cancel", role: .cancel) { resetConfirmCategory = nil }
            Button("Reset") {
                guard let category = resetConfirmCategory else { return }
                settings.resetUnitOrder(for: category)
                let visibility = Dictionary(uniqueKeysWithValues: unitPrefs.map { ($0.symbol, $0.visible) })
                unitPrefs = (allUnits[category] ?? []).map {
                    UnitPref(symbol: $0.symbol, name: $0.name, visible: visibility[$0.symbol] ?? true)
                }
                resetConfirmCategory = nil
            }
        } message: {
            Text("This will restore the default unit order for \(resetConfirmCategory?.displayName ?? ""). Show/hide settings for these units won't change.")
        }
    }

    private var themeRow: some View {
        HStack {
            Text(themeLabel(settings.themeMode)).font(.body)
            Spacer()
            Picker("", selection: Binding(
                get: { settings.themeMode },
                set: { settings.themeMode = $0; onThemeChange($0) }
            )) {
                Image(systemName: "sun.max").tag(ThemeMode.light)
                Image(systemName: "circle.lefthalf.filled").tag(ThemeMode.system)
                Image(systemName: "moon").tag(ThemeMode.dark)
            }
            .pickerStyle(.segmented)
            .frame(width: 150)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private func themeLabel(_ mode: ThemeMode) -> String {
        switch mode {
        case .light: return "Light"
        case .system: return "System Default"
        case .dark: return "Dark"
        }
    }

    private func sectionLabel(_ text: String) -> some View {
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(colors.primary)
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 4)
    }
}
