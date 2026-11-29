import Foundation

/// Unit conversion categories. Ported 1:1 from Category.kt.
enum Category: String, CaseIterable, Codable, Identifiable {
    case acceleration = "ACCELERATION"
    case area = "AREA"
    case density = "DENSITY"
    case digitalStorage = "DIGITAL_STORAGE"
    case energy = "ENERGY"
    case force = "FORCE"
    case length = "LENGTH"
    case mass = "MASS"
    case massFlow = "MASS_FLOW"
    case moment = "MOMENT"
    case power = "POWER"
    case pressure = "PRESSURE"
    case speed = "SPEED"
    case stiffness = "STIFFNESS"
    case temperature = "TEMPERATURE"
    case time = "TIME"
    case uniformLoad = "UNIFORM_LOAD"
    case volume = "VOLUME"
    case volumetricFlow = "VOLUMETRIC_FLOW"

    var id: String { rawValue }

    var baseUnitSymbol: String {
        switch self {
        case .acceleration: return "m/s²"
        case .area: return "m²"
        case .density: return "kg/m³"
        case .digitalStorage: return "bit"
        case .energy: return "J"
        case .force: return "N"
        case .length: return "m"
        case .mass: return "kg"
        case .massFlow: return "kg/s"
        case .moment: return "Nm"
        case .power: return "W"
        case .pressure: return "Pa"
        case .speed: return "m/s"
        case .stiffness: return "N/mm"
        case .temperature: return "K"
        case .time: return "s"
        case .uniformLoad: return "N/mm"
        case .volumetricFlow: return "m³/hr"
        case .volume: return "m³"
        }
    }

    /// Display label, e.g. "MASS_FLOW" -> "Mass Flow".
    var displayName: String {
        rawValue
            .split(separator: "_")
            .map { $0.lowercased().prefix(1).uppercased() + $0.lowercased().dropFirst() }
            .joined(separator: " ")
    }
}
