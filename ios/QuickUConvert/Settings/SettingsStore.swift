import Foundation
import SwiftUI

/// Persists and exposes app settings over `UserDefaults`. Ported from
/// `SettingsRepository` in Settings.kt (`AllUnits` now lives in AllUnits.swift).
final class SettingsStore: ObservableObject {
    static let defaultPrimaryColorARGB: UInt32 = 0xFF3D5A99

    private let defaults: UserDefaults

    @Published var themeMode: ThemeMode {
        didSet { defaults.set(themeMode.rawValue, forKey: Keys.theme) }
    }
    @Published var primaryColorARGB: UInt32 {
        didSet { defaults.set(Int64(primaryColorARGB), forKey: Keys.primaryColor) }
    }
    @Published var lastCategory: Category {
        didSet { defaults.set(lastCategory.rawValue, forKey: Keys.lastCategory) }
    }
    @Published var hasSeenIntro: Bool {
        didSet { defaults.set(hasSeenIntro, forKey: Keys.introSeen) }
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        themeMode = ThemeMode(rawValue: defaults.string(forKey: Keys.theme) ?? "") ?? .system
        if defaults.object(forKey: Keys.primaryColor) != nil {
            primaryColorARGB = UInt32(truncatingIfNeeded: defaults.integer(forKey: Keys.primaryColor))
        } else {
            primaryColorARGB = Self.defaultPrimaryColorARGB
        }
        lastCategory = Category(rawValue: defaults.string(forKey: Keys.lastCategory) ?? "") ?? .length
        hasSeenIntro = defaults.bool(forKey: Keys.introSeen)
    }

    var primaryColor: Color { Color(argb: primaryColorARGB) }

    func getUnitPrefs(for category: Category) -> [UnitPref] {
        guard let units = allUnits[category] else { return [] }
        let allSymbols = units.map(\.symbol)
        let hidden = hiddenSymbols(category)
        let order = orderedSymbols(category)
        let ordered = order.isEmpty ? allSymbols : order + allSymbols.filter { !order.contains($0) }
        let namesBySymbol = Dictionary(uniqueKeysWithValues: units.map { ($0.symbol, $0.name) })
        return ordered.map { UnitPref(symbol: $0, name: namesBySymbol[$0] ?? $0, visible: !hidden.contains($0)) }
    }

    func getCatPrefs() -> [CatPref] {
        let hidden = hiddenCategories()
        return Category.allCases.map { CatPref(name: $0.rawValue, visible: !hidden.contains($0)) }
    }

    func resetUnitOrder(for category: Category) {
        defaults.removeObject(forKey: orderKey(category))
    }

    func saveUnitPrefs(for category: Category, unitPrefs: [UnitPref], catPrefs: [CatPref]) {
        // Assumes all symbols are unique (same assumption as the Kotlin repo).
        defaults.set(unitPrefs.map(\.symbol).joined(separator: ","), forKey: orderKey(category))
        defaults.set(unitPrefs.filter { !$0.visible }.map(\.symbol).joined(separator: ","), forKey: hiddenKey(category))
        defaults.set(catPrefs.filter { !$0.visible }.map(\.name).joined(separator: ","), forKey: Keys.hiddenCategories)
    }

    func visibleUnits(for category: Category) -> [UnitDefinition] {
        guard let all = allUnits[category] else { return [] }
        let visibleSymbols = getUnitPrefs(for: category).filter(\.visible).map(\.symbol)
        return visibleSymbols.compactMap { sym in all.first { $0.symbol == sym } }
    }

    func visibleCategories() -> [Category] {
        getCatPrefs().filter(\.visible).compactMap { Category(rawValue: $0.name) }
    }

    private func orderedSymbols(_ category: Category) -> [String] {
        (defaults.string(forKey: orderKey(category)) ?? "")
            .split(separator: ",").map(String.init).filter { !$0.isEmpty }
    }

    private func hiddenSymbols(_ category: Category) -> Set<String> {
        Set((defaults.string(forKey: hiddenKey(category)) ?? "")
            .split(separator: ",").map(String.init).filter { !$0.isEmpty })
    }

    private func hiddenCategories() -> Set<Category> {
        Set((defaults.string(forKey: Keys.hiddenCategories) ?? "")
            .split(separator: ",").compactMap { Category(rawValue: String($0)) })
    }

    private func orderKey(_ category: Category) -> String { "unit_order_\(category.rawValue)" }
    private func hiddenKey(_ category: Category) -> String { "unit_hidden_\(category.rawValue)" }

    private enum Keys {
        static let theme = "theme_mode"
        static let primaryColor = "primary_color"
        static let introSeen = "intro_seen"
        static let lastCategory = "last_category"
        static let hiddenCategories = "HiddenCategories"
    }
}
