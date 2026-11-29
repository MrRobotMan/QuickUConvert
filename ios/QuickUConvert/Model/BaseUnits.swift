import BigDecimal

/// Collection of base (SI) units. Ported from BaseUnits.kt.

let earthGravity: BigDecimal = BigDecimal("9.80665") // m/s^2
let speedOfLight: BigDecimal = 299_792_458 // m/s

let bitUnit = UnitDefinition("bit", "Bits", .digitalStorage) { $0 }
let meterUnit = UnitDefinition("m", "Meters", .length) { $0 }
let secondUnit = UnitDefinition("s", "Seconds", .time) { $0 }
let kilogramUnit = UnitDefinition("kg", "Kilograms", .mass) { $0 }
let kelvinUnit = TemperatureUnit("K", "Kelvin", { $0 }, { $0 })
let newtonUnit = UnitDefinition("N", "Newton", .force) { $0 }
let meterPerSecondSquaredUnit = UnitDefinition("m/s²", "Meters per second squared", .acceleration) { $0 }
let squareMeterUnit = UnitDefinition("m²", "Square meters", .area) { $0 }
let cubicMeterUnit = UnitDefinition("m³", "Meters cubed", .volume) { $0 }
let kilogramPerCubicMeterUnit = UnitDefinition("kg/m³", "Kilograms per meter cubed", .density) { $0 }
let jouleUnit = UnitDefinition("J", "Joules", .energy) { $0 }
let kilogramPerSecondUnit = UnitDefinition("kg/s", "Kilograms per second", .massFlow) { $0 }
let newtonMeterUnit = UnitDefinition("N⋅m", "Newton-meters", .moment) { $0 }
let wattUnit = UnitDefinition("W", "Watts", .power) { $0 }
let pascalUnit = UnitDefinition("Pa", "Pascals", .pressure) { $0 }
let meterPerSecondUnit = UnitDefinition("m/s", "Meters per second", .speed) { $0 }
let newtonPerMeterUnit = UnitDefinition("N/m", "Newtons per meter", .stiffness) { $0 }
let cubicMeterPerSecondUnit = UnitDefinition("m³/s", "CubicMeters per second", .volumetricFlow) { $0 }
