enum ThemeMode: String, CaseIterable {
    case system = "SYSTEM"
    case light = "LIGHT"
    case dark = "DARK"
}

struct UnitPref: Identifiable, Equatable {
    let symbol: String
    let name: String
    var visible: Bool
    var id: String { symbol }
}

struct CatPref: Identifiable, Equatable {
    let name: String
    var visible: Bool
    var id: String { name }
}
