import BigDecimal

/// Collection of derived units, grouped by category. Ported from
/// DerivedUnits.kt. Division uses `dividing(by:)` (see Precision.swift)
/// rather than `/` or `divide(_:)`, since both of the latter can produce
/// NaN/throw on a non-terminating decimal quotient.

// MARK: - Constants

let kilo: BigDecimal = 1000
let mega = kilo * kilo
let giga = kilo * mega
let kibi: BigDecimal = 1024
let mebi = kibi * kibi
let gibi = kibi * mebi

// MARK: - Acceleration

let inchPerSecondSquaredUnit = UnitDefinition("in/s²", "Inches per second squared", .acceleration) { inchUnit.standardize($0) }
let footPerSecondSquaredUnit = UnitDefinition("ft/s²", "Feet per second squared", .acceleration) { footUnit.standardize($0) }
let centimeterPerSecondSquaredUnit = UnitDefinition("cm/s²", "Centimeters per second squared", .acceleration) { $0.dividing(by: 100) }
let millimeterPerSecondSquaredUnit = UnitDefinition("mm/s²", "Millimeters per second squared", .acceleration) { $0.dividing(by: 1000) }
let earthGravityUnit = UnitDefinition("g", "Earth gravity", .acceleration) { earthGravity * $0 }

let accelerationUnits: [UnitDefinition] = [
    earthGravityUnit, meterPerSecondSquaredUnit, centimeterPerSecondSquaredUnit, millimeterPerSecondSquaredUnit,
    inchPerSecondSquaredUnit, footPerSecondSquaredUnit
]

// MARK: - Area

let squareInchUnit = UnitDefinition("in²", "Square inches", .area) { inchUnit.standardize(1).pow(2) * $0 }
let squareFootUnit = UnitDefinition("ft²", "Square feet", .area) { footUnit.standardize(1).pow(2) * $0 }
let squareYardUnit = UnitDefinition("yd²", "Square yards", .area) { yardUnit.standardize(1).pow(2) * $0 }
let squareMileUnit = UnitDefinition("mi²", "Square miles", .area) { mileUnit.standardize(1).pow(2) * $0 }
let squareKilometerUnit = UnitDefinition("km²", "Square kilometers", .area) { $0 * mega }
let squareCentimeterUnit = UnitDefinition("cm²", "Square centimeters", .area) { $0.dividing(by: 10_000) }
let squareMillimeterUnit = UnitDefinition("mm²", "Square millimeters", .area) { $0.dividing(by: mega) }
let hectareUnit = UnitDefinition("ha", "Hectares", .area) { $0 * 10_000 }
let acreUnit = UnitDefinition("ac", "Acres", .area) { (4840 as BigDecimal) * squareYardUnit.standardize($0) }

let areaUnits: [UnitDefinition] = [
    squareKilometerUnit, squareMeterUnit, squareCentimeterUnit, squareMillimeterUnit,
    squareMileUnit, squareYardUnit, squareFootUnit, squareInchUnit,
    hectareUnit, acreUnit
]

// MARK: - Density

let kilogramPerLiterUnit = UnitDefinition("kg/L", "Kilograms per liter", .density) { $0 * kilo }
let kilogramPerCubicCentimeterUnit = UnitDefinition("kg/cm³", "Kilograms per centimeter cubed", .density) { $0 * mega }
let gramPerCubicCentimeterUnit = UnitDefinition("g/cm³", "Grams per centimeter cubed", .density) { $0 * kilo }
let milligramPerDeciliterUnit = UnitDefinition("mg/dL", "Milligrams per deciliter", .density) { $0.dividing(by: 100) }
let poundPerCubicInchUnit = UnitDefinition("lb/in³", "Pounds per inch cubed", .density) {
    poundMassUnit.standardize(1).dividing(by: cubicInchUnit.standardize(1)) * $0
}
let poundPerCubicFootUnit = UnitDefinition("lb/ft³", "Pounds per foot cubed", .density) {
    poundMassUnit.standardize(1).dividing(by: cubicFootUnit.standardize(1)) * $0
}
let poundPerCubicYardUnit = UnitDefinition("lb/yd³", "Pounds per yard cubed", .density) {
    poundMassUnit.standardize(1).dividing(by: cubicYardUnit.standardize(1)) * $0
}
let poundPerCubicGallonUnit = UnitDefinition("lb/gal", "Pounds per gallon cubed", .density) {
    poundMassUnit.standardize(1).dividing(by: gallonUnit.standardize(1)) * $0
}
let ouncePerCubicGallonUnit = UnitDefinition("oz/gal", "Ounces per gallon cubed", .density) {
    ounceUnit.standardize(1).dividing(by: gallonUnit.standardize(1)) * $0
}
let specificGravityUnit = UnitDefinition("SG", "Specific Gravity", .density) { $0 * 1000 }

let densityUnits: [UnitDefinition] = [
    kilogramPerCubicMeterUnit, kilogramPerLiterUnit, kilogramPerCubicCentimeterUnit,
    gramPerCubicCentimeterUnit, milligramPerDeciliterUnit, poundPerCubicInchUnit,
    poundPerCubicFootUnit, poundPerCubicYardUnit, poundPerCubicGallonUnit, ouncePerCubicGallonUnit,
    specificGravityUnit
]

// MARK: - Digital Storage
// K * K = M, K * M = G, M * M = T, M * G = P, G * G = E

let byteUnit = UnitDefinition("B", "Bytes", .digitalStorage) { $0 * 8 }
let kiloByteUnit = UnitDefinition("kB", "Kilobytes", .digitalStorage) { $0 * kilo * 8 }
let megaByteUnit = UnitDefinition("MB", "Megabytes", .digitalStorage) { $0 * mega * 8 }
let gigaByteUnit = UnitDefinition("GB", "Gigabytes", .digitalStorage) { $0 * giga * 8 }
let teraByteUnit = UnitDefinition("TB", "Terabytes", .digitalStorage) { $0 * mega * mega * 8 }
let petaByteUnit = UnitDefinition("PB", "Petabytes", .digitalStorage) { $0 * mega * giga * 8 }
let exaByteUnit = UnitDefinition("EB", "Exabytes", .digitalStorage) { $0 * giga * giga * 8 }
let kibiByteUnit = UnitDefinition("KiB", "Kibibytes", .digitalStorage) { $0 * kibi * 8 }
let mebiByteUnit = UnitDefinition("MiB", "Mebibytes", .digitalStorage) { $0 * mebi * 8 }
let gibiByteUnit = UnitDefinition("GiB", "Gibibytes", .digitalStorage) { $0 * gibi * 8 }
let tebiByteUnit = UnitDefinition("TiB", "Tebibytes", .digitalStorage) { $0 * mebi * mebi * 8 }
let pebiByteUnit = UnitDefinition("PiB", "Pebibytes", .digitalStorage) { $0 * mebi * gibi * 8 }
let exbiByteUnit = UnitDefinition("EiB", "Exbibytes", .digitalStorage) { $0 * gibi * gibi * 8 }
let kiloBitUnit = UnitDefinition("kbit", "Kilobits", .digitalStorage) { $0 * kilo }
let megaBitUnit = UnitDefinition("Mbit", "Megabits", .digitalStorage) { $0 * mega }
let gigaBitUnit = UnitDefinition("Gbit", "Gigabits", .digitalStorage) { $0 * giga }
let teraBitUnit = UnitDefinition("Tbit", "Terabits", .digitalStorage) { $0 * mega * mega }
let petaBitUnit = UnitDefinition("Pbit", "Petabits", .digitalStorage) { $0 * mega * giga }
let exaBitUnit = UnitDefinition("Ebit", "Exabits", .digitalStorage) { $0 * giga * giga }
let kibiBitUnit = UnitDefinition("Kibit", "Kibibits", .digitalStorage) { $0 * kibi }
let mebiBitUnit = UnitDefinition("Mibit", "Mebibits", .digitalStorage) { $0 * mebi }
let gibiBitUnit = UnitDefinition("Gibit", "Gibibits", .digitalStorage) { $0 * gibi }
let tebiBitUnit = UnitDefinition("Tibit", "Tebibits", .digitalStorage) { $0 * mebi * mebi }
let pebiBitUnit = UnitDefinition("Pibit", "Pebibits", .digitalStorage) { $0 * mebi * gibi }
let exbiBitUnit = UnitDefinition("Eibit", "Exbibits", .digitalStorage) { $0 * gibi * gibi }

let digitalStorageUnits: [UnitDefinition] = [
    byteUnit, kiloByteUnit, megaByteUnit, gigaByteUnit, teraByteUnit, petaByteUnit, exaByteUnit,
    kibiByteUnit, mebiByteUnit, gibiByteUnit, tebiByteUnit, pebiByteUnit, exbiByteUnit,
    bitUnit, kiloBitUnit, megaBitUnit, gigaBitUnit, teraBitUnit, petaBitUnit, exaBitUnit,
    kibiBitUnit, mebiBitUnit, gibiBitUnit, tebiBitUnit, pebiBitUnit, exbiBitUnit
]

// MARK: - Energy

let kiloJouleUnit = UnitDefinition("kJ", "Kilojoules", .energy) { $0 * kilo }
let megaJouleUnit = UnitDefinition("MJ", "Megajoules", .energy) { $0 * mega }
let kiloWattHourUnit = UnitDefinition("kw⋅h", "Kilowatt-hours", .energy) { $0 * 3_600_000 }
let calorieUnit = UnitDefinition("cal", "Calories", .energy) { $0 * BigDecimal("4.1868") }
let kiloCalorieUnit = UnitDefinition("kcal", "Kilocalorie", .energy) { $0 * BigDecimal("4186.8") }
let btuUnit = UnitDefinition("BTU", "BTUs", .energy) { $0 * BigDecimal("1055.05585262") }
let kiloBtuUnit = UnitDefinition("kBTU", "KiloBTUs", .energy) { btuUnit.standardize($0) * kilo }
let ergUnit = UnitDefinition("erg", "Ergs", .energy) { $0 * BigDecimal("1E-7") }

let energyUnits: [UnitDefinition] = [
    jouleUnit, kiloJouleUnit, megaJouleUnit, kiloWattHourUnit, calorieUnit, kiloCalorieUnit,
    btuUnit, kiloBtuUnit, ergUnit
]

// MARK: - Forces

let kilonewtonUnit = UnitDefinition("kN", "Kilonewtons", .force) { newtonUnit.standardize($0) * kilo }
let kilogramForceUnit = UnitDefinition("kgf", "Kilograms (force)", .force) { $0 * earthGravity }
let dyneUnit = UnitDefinition("dyn", "Dynes", .force) { newtonUnit.standardize($0).dividing(by: 100_000) }
let poundForceUnit = UnitDefinition("lbf", "Pounds (force)", .force) { $0 * (earthGravity * poundMassUnit.standardize(1)) }
let kipsUnit = UnitDefinition("kip", "Thousand Pounds", .force) { poundForceUnit.standardize($0) * kilo }
let poundalUnit = UnitDefinition("pdl", "Poundals", .force) {
    poundMassUnit.standardize($0) * footPerSecondSquaredUnit.standardize(1)
}

let forceUnits: [UnitDefinition] = [
    newtonUnit, kilonewtonUnit, kilogramForceUnit, dyneUnit, poundForceUnit, kipsUnit, poundalUnit
]

// MARK: - Length

let kilometerUnit = UnitDefinition("km", "Kilometers", .length) { $0 * kilo }
let centimeterUnit = UnitDefinition("cm", "Centimeters", .length) { $0.dividing(by: 100) }
let millimeterUnit = UnitDefinition("mm", "Millimeters", .length) { $0.dividing(by: kilo) }
let micrometerUnit = UnitDefinition("μm", "Micrometers", .length) { $0.dividing(by: mega) }
let nanometerUnit = UnitDefinition("nm", "Nanometers", .length) { $0.dividing(by: giga) }
let inchUnit = UnitDefinition("in", "Inches", .length) { $0 * BigDecimal("0.0254") }
let footUnit = UnitDefinition("ft", "Feet", .length) { $0 * BigDecimal("0.3048") }
let yardUnit = UnitDefinition("yd", "Yards", .length) { $0 * BigDecimal("0.3048") * 3 }
let mileUnit = UnitDefinition("mi", "Miles", .length) { $0 * BigDecimal("0.3048") * 5_280 }
let thouUnit = UnitDefinition("mils", "Mils (Thous)", .length) { $0 * BigDecimal("0.0254").dividing(by: kilo) }
let nauticalMileUnit = UnitDefinition("nmi", "Nautical miles", .length) { $0 * 1852 }
let fathomUnit = UnitDefinition("ftm", "Fathoms", .length) { footUnit.standardize($0) * 6 }
let rodUnit = UnitDefinition("rd", "Rods", .length) { footUnit.standardize($0) * BigDecimal("16.5") }
let chainUnit = UnitDefinition("ch", "Chains", .length) { rodUnit.standardize($0) * 4 }
let furlongUnit = UnitDefinition("fur", "Furlongs", .length) { mileUnit.standardize($0).dividing(by: 8) }
let angstromUnit = UnitDefinition("Å", "Angstroms", .length) { $0 * BigDecimal("1E-10") }
let lightYearUnit = UnitDefinition("ly", "Light years", .length) {
    $0 * (speedOfLight * yearUnit.standardize(1))
}

let lengthUnits: [UnitDefinition] = [
    kilometerUnit, meterUnit, centimeterUnit, millimeterUnit, micrometerUnit,
    nanometerUnit, inchUnit, thouUnit, footUnit, yardUnit,
    mileUnit, rodUnit, chainUnit, furlongUnit, nauticalMileUnit,
    fathomUnit, angstromUnit, lightYearUnit
]

// MARK: - Mass

let gramUnit = UnitDefinition("gm", "Grams", .mass) { $0.dividing(by: kilo) }
let milligramUnit = UnitDefinition("mg", "Milligrams", .mass) { $0.dividing(by: mega) }
let poundMassUnit = UnitDefinition("lb", "Pounds (mass)", .mass) { $0 * BigDecimal("0.45359237") }
let ounceUnit = UnitDefinition("oz", "Ounces", .mass) { poundMassUnit.standardize($0).dividing(by: 16) }
let stoneUnit = UnitDefinition("st", "Stones", .mass) { poundMassUnit.standardize($0) * 14 }
let hundredweightShortUnit = UnitDefinition("cwt (short)", "Hundredweights (short)", .mass) { poundMassUnit.standardize($0) * 100 }
let hundredweightLongUnit = UnitDefinition("cwt (long)", "Hundredweights (long)", .mass) { poundMassUnit.standardize($0) * 112 }
let grainUnit = UnitDefinition("gr", "Grains", .mass) { $0 * BigDecimal("64.79891E-6") }
let shortTonUnit = UnitDefinition("tn", "Tons (short)", .mass) { poundMassUnit.standardize($0) * 2000 }
let longTonUnit = UnitDefinition("LT", "Tons (long)", .mass) { poundMassUnit.standardize($0) * 2240 }
let tonneUnit = UnitDefinition("T", "Tonnes (metric)", .mass) { $0 * 1000 }
let caratUnit = UnitDefinition("ct", "Carats", .mass) { $0 * BigDecimal("0.0002") }

let massUnits: [UnitDefinition] = [
    kilogramUnit, gramUnit, milligramUnit, poundMassUnit, ounceUnit,
    stoneUnit, hundredweightShortUnit, hundredweightLongUnit,
    shortTonUnit, longTonUnit, tonneUnit, grainUnit, caratUnit
]

// MARK: - Mass Flow Rate

let kilogramPerMinuteUnit = UnitDefinition("kg/min", "Kilograms per minute", .massFlow) { $0.dividing(by: 60) }
let kilogramPerHourUnit = UnitDefinition("kg/hr", "Kilograms per hour", .massFlow) { $0.dividing(by: 3600) }
let gramPerSecondUnit = UnitDefinition("g/s", "Grams per second", .massFlow) { $0.dividing(by: 1000) }
let gramPerMinuteUnit = UnitDefinition("g/min", "Grams per minute", .massFlow) { $0.dividing(by: 60_000) }
let gramPerHourUnit = UnitDefinition("g/hr", "Grams per hour", .massFlow) { $0.dividing(by: 3_600_000) }
let poundPerSecondUnit = UnitDefinition("lb/s", "Pounds per second", .massFlow) { poundMassUnit.standardize($0) }
let poundPerMinuteUnit = UnitDefinition("lb/min", "Pounds per minute", .massFlow) { poundPerSecondUnit.standardize($0).dividing(by: 60) }
let poundPerHourUnit = UnitDefinition("lb/hr", "Pounds per hour", .massFlow) { poundPerSecondUnit.standardize($0).dividing(by: 3600) }
let ouncePerSecondUnit = UnitDefinition("oz/s", "Ounces per second", .massFlow) { ounceUnit.standardize($0) }
let ouncePerMinuteUnit = UnitDefinition("oz/min", "Ounces per minute", .massFlow) { ouncePerSecondUnit.standardize($0).dividing(by: 60) }
let ouncePerHourUnit = UnitDefinition("oz/hr", "Ounces per hour", .massFlow) { ouncePerSecondUnit.standardize($0).dividing(by: 3600) }

let massFlowUnits: [UnitDefinition] = [
    kilogramPerSecondUnit, kilogramPerMinuteUnit, kilogramPerHourUnit,
    gramPerSecondUnit, gramPerMinuteUnit, gramPerHourUnit,
    poundPerSecondUnit, poundPerMinuteUnit, poundPerHourUnit,
    ouncePerSecondUnit, ouncePerMinuteUnit, ouncePerHourUnit
]

// MARK: - Moments / Torques

let kilonewtonMeterUnit = UnitDefinition("kN⋅m", "Kilonewton-meters", .moment) { $0 * kilo }
let newtonCentimeterUnit = UnitDefinition("N⋅cm", "Newton-centimeters", .moment) { $0 * BigDecimal("0.01") }
let newtonMillimeterUnit = UnitDefinition("N⋅mm", "Newton-millimeters", .moment) { $0 * BigDecimal("0.001") }
let kilogramForceMeterUnit = UnitDefinition("kg⋅m", "Kilogram-meters", .moment) { $0 * earthGravity }
let kilogramForceCentimeterUnit = UnitDefinition("kg⋅cm", "Kilogram-centimeters", .moment) { $0 * earthGravity * BigDecimal("0.01") }
let kilogramForceMillimeterUnit = UnitDefinition("kg⋅mm", "Kilogram-millimeters", .moment) { $0 * earthGravity * BigDecimal("0.001") }
let footPoundUnit = UnitDefinition("ft⋅lb", "Foot-pounds", .moment) { poundForceUnit.standardize($0) * footUnit.standardize(1) }
let footKipUnit = UnitDefinition("ft⋅kip", "Thousand Foot-pounds", .moment) { kipsUnit.standardize($0) * footUnit.standardize(1) }
let inchPoundUnit = UnitDefinition("in⋅lb", "Inch-pounds", .moment) { poundForceUnit.standardize($0) * inchUnit.standardize(1) }
let inchKipUnit = UnitDefinition("in⋅kip", "Thousand Inch-pounds", .moment) { kipsUnit.standardize($0) * inchUnit.standardize(1) }

let momentUnits: [UnitDefinition] = [
    kilonewtonMeterUnit, newtonMeterUnit, newtonCentimeterUnit, newtonMillimeterUnit,
    kilogramForceMeterUnit, kilogramForceCentimeterUnit, kilogramForceMillimeterUnit,
    footPoundUnit, footKipUnit, inchPoundUnit, inchKipUnit
]

// MARK: - Power

let kilowattUnit = UnitDefinition("kW", "Kilowatts", .power) { $0 * kilo }
let megawattUnit = UnitDefinition("MW", "Megawatts", .power) { $0 * mega }
let gigawattUnit = UnitDefinition("GW", "Gigawatts", .power) { $0 * giga }
let ergPerSecondUnit = UnitDefinition("erg/s", "Ergs per second", .power) { $0 * BigDecimal("1E-7") }
let caloriePerSecondUnit = UnitDefinition("cal/s", "Calories per second", .power) { $0 * BigDecimal("4.1868") }
let btuPerSecondUnit = UnitDefinition("BTU/s", "BTUs per second", .power) { btuUnit.standardize($0) }
let btuPerMinuteUnit = UnitDefinition("BTU/min", "BTUs per minute", .power) { btuUnit.standardize($0).dividing(by: 60) }
let btuPerHourUnit = UnitDefinition("BTU/hr", "BTUs per hour", .power) { btuUnit.standardize($0).dividing(by: 3600) }
let tonOfRefrigerationUnit = UnitDefinition("TR", "Tons of refrigeration", .power) { btuPerHourUnit.standardize($0) * 12_000 }
let horsePowerUnit = UnitDefinition("HP", "Horsepower", .power) { footPoundUnit.standardize($0) * 550 }
let metricHorsePowerUnit = UnitDefinition("PS", "Metric horsepower", .power) { kilogramForceUnit.standardize($0) * 75 }

let powerUnits: [UnitDefinition] = [
    wattUnit, kilowattUnit, megawattUnit, gigawattUnit, ergPerSecondUnit, caloriePerSecondUnit,
    btuPerSecondUnit, btuPerMinuteUnit, btuPerHourUnit, tonOfRefrigerationUnit,
    horsePowerUnit, metricHorsePowerUnit
]

// MARK: - Pressure

let kiloPascalUnit = UnitDefinition("kPa", "Kilopascals", .pressure) { $0 * kilo }
let megaPascalUnit = UnitDefinition("MPa (N/mm²)", "Megapascals", .pressure) { $0 * mega }
let gigaPascalUnit = UnitDefinition("GPa", "Gigapascals", .pressure) { $0 * giga }
let kilogramPerSquareCentimeterUnit = UnitDefinition("kg/cm²", "Kilograms per square centimeter", .pressure) { $0 * earthGravity }
let gramPerSquareCentimeterUnit = UnitDefinition("gm/cm²", "Grams per square centimeter", .pressure) { $0 * earthGravity * 10 }
let dynePerSquareCentimeterUnit = UnitDefinition("dyne/cm²", "Dynes per square centimeter", .pressure) { $0.dividing(by: 10) }
let barUnit = UnitDefinition("bar", "Bars", .pressure) { $0 * 100_000 }
let atmosphereUnit = UnitDefinition("atm", "Atmospheres", .pressure) { $0 * 101_325 }
let poundPerSquareInchUnit = UnitDefinition("psi", "Pounds per square inch", .pressure) {
    poundForceUnit.standardize($0).dividing(by: squareInchUnit.standardize(1))
}
let kipPerSquareInchUnit = UnitDefinition("ksi", "Thousand Pounds per square inch", .pressure) {
    kipsUnit.standardize($0).dividing(by: squareInchUnit.standardize(1))
}
let poundPerSquareFootUnit = UnitDefinition("psf", "Pounds per square foot", .pressure) {
    poundForceUnit.standardize($0).dividing(by: squareFootUnit.standardize(1))
}
// Water column pressure: density (ρ) * length * g
// ρH₂O @ 60F = 998.98kg/m^2, ρH₂O @ 4C = 1000kg/m^2 (convention), ρHg @ 0C = 13595.1kg/m^2
let inchOfWaterUnit = UnitDefinition("inH₂O", "Inches of water @ 60°F", .pressure) { $0 * BigDecimal("998.98") * inchUnit.standardize(1) * earthGravity }
let footOfWaterUnit = UnitDefinition("ftH₂O", "Feet of water @ 60°F", .pressure) { $0 * BigDecimal("998.98") * footUnit.standardize(1) * earthGravity }
let millimeterOfWaterUnit = UnitDefinition("mmH₂O", "Millimeters of water @ 4°C", .pressure) { $0 * 1000 * millimeterUnit.standardize(1) * earthGravity }
let inchOfMercuryUnit = UnitDefinition("inHg", "Inches of mercury @ 32°F", .pressure) { $0 * BigDecimal("13595.1") * inchUnit.standardize(1) * earthGravity }
let millimeterOfMercuryUnit = UnitDefinition("mmHg", "Millimeters of mercury @ 0°C", .pressure) { $0 * BigDecimal("13595.1") * millimeterUnit.standardize(1) * earthGravity }

let pressureUnits: [UnitDefinition] = [
    pascalUnit, kiloPascalUnit, megaPascalUnit, gigaPascalUnit, kilogramPerSquareCentimeterUnit,
    gramPerSquareCentimeterUnit, dynePerSquareCentimeterUnit, barUnit, atmosphereUnit,
    poundPerSquareInchUnit, kipPerSquareInchUnit, poundPerSquareFootUnit, inchOfWaterUnit,
    footOfWaterUnit, millimeterOfWaterUnit, inchOfMercuryUnit, millimeterOfMercuryUnit
]

// MARK: - Speed

let meterPerMinuteUnit = UnitDefinition("m/min", "Meters per minute", .speed) { $0.dividing(by: 60) }
let centimeterPerSecondUnit = UnitDefinition("cm/s", "Centimeters per second", .speed) { $0.dividing(by: 100) }
let centimeterPerMinuteUnit = UnitDefinition("cm/min", "Centimeters per minute", .speed) { $0.dividing(by: 6000) }
let inchPerSecondUnit = UnitDefinition("in/s", "Inches per second", .speed) { inchUnit.standardize($0) }
let inchPerMinuteUnit = UnitDefinition("in/min", "Inches per minute", .speed) { inchUnit.standardize($0).dividing(by: 60) }
let footPerSecondUnit = UnitDefinition("ft/s", "Feet per second", .speed) { footUnit.standardize($0) }
let footPerMinuteUnit = UnitDefinition("ft/min", "Feet per minute", .speed) { footUnit.standardize($0).dividing(by: 60) }
let yardPerSecondUnit = UnitDefinition("yd/s", "Yards per second", .speed) { yardUnit.standardize($0) }
let yardPerMinuteUnit = UnitDefinition("yd/min", "Yards per minute", .speed) { yardUnit.standardize($0).dividing(by: 60) }
let milePerHourUnit = UnitDefinition("mph", "Miles per hour", .speed) { mileUnit.standardize($0).dividing(by: 3600) }
let kilometerPerHourUnit = UnitDefinition("kph", "Kilometers per hour", .speed) { $0.dividing(by: BigDecimal("3.6")) }

let speedUnits: [UnitDefinition] = [
    meterPerSecondUnit, meterPerMinuteUnit, centimeterPerSecondUnit, centimeterPerMinuteUnit,
    inchPerSecondUnit, inchPerMinuteUnit, footPerSecondUnit, footPerMinuteUnit, yardPerSecondUnit,
    yardPerMinuteUnit, milePerHourUnit, kilometerPerHourUnit
]

// MARK: - Stiffness / Uniform Load

let newtonPerCentimeterUnit = UnitDefinition("N/cm", "Newtons per centimeter", .stiffness) { $0 * 100 }
let newtonPerMillimeterUnit = UnitDefinition("N/mm (kN/m)", "Newtons per millimeter", .stiffness) { $0 * kilo }
let kilonewtonPerMillimeterUnit = UnitDefinition("kN/mm", "Kilonewtons per millimeter", .stiffness) { $0 * mega }
let kilogramPerMeterUnit = UnitDefinition("kgf/m", "Kilograms per meter", .stiffness) { $0 * earthGravity }
let kilogramPerMillimeterUnit = UnitDefinition("kgf/mm", "Kilograms per millimeter", .stiffness) { $0 * earthGravity * kilo }
let poundPerInchUnit = UnitDefinition("lbf/in", "Pounds per inch", .stiffness) { poundForceUnit.standardize($0).dividing(by: inchUnit.standardize(1)) }
let poundPerFootUnit = UnitDefinition("lbf/ft", "Pounds per foot", .stiffness) { poundForceUnit.standardize($0).dividing(by: footUnit.standardize(1)) }
let kipPerInchUnit = UnitDefinition("kip/in", "Thousand pounds per inch", .stiffness) { kipsUnit.standardize($0).dividing(by: inchUnit.standardize(1)) }
let kipPerFootUnit = UnitDefinition("kip/ft", "Thousand pounds per foot", .stiffness) { kipsUnit.standardize($0).dividing(by: footUnit.standardize(1)) }

let stiffnessUnits: [UnitDefinition] = [
    newtonPerMeterUnit, newtonPerCentimeterUnit, newtonPerMillimeterUnit,
    kilonewtonPerMillimeterUnit, kilogramPerMeterUnit, kilogramPerMillimeterUnit,
    poundPerInchUnit, poundPerFootUnit, kipPerInchUnit, kipPerFootUnit
]
let uniformLoadUnits: [UnitDefinition] = [
    newtonPerMeterUnit, kilogramPerMeterUnit, poundPerInchUnit, poundPerFootUnit, kipPerInchUnit, kipPerFootUnit
]

// MARK: - Temperatures

let centigradeUnit = TemperatureUnit("°C", " Degrees Centigrade", { BigDecimal("273.15") + $0 }, { $0 - BigDecimal("273.15") })
let fahrenheitUnit = TemperatureUnit("°F", " Degrees Fahrenheit", { (BigDecimal("459.67") + $0).dividing(by: BigDecimal("1.8")) }, { ($0 * BigDecimal("1.8")) - BigDecimal("459.67") })
let rankineUnit = TemperatureUnit("°R", " Degrees Rankine", { $0.dividing(by: BigDecimal("1.8")) }, { $0 * BigDecimal("1.8") })

let temperatureUnits: [UnitDefinition] = [centigradeUnit, fahrenheitUnit, kelvinUnit, rankineUnit]

// MARK: - Time

let millisecondUnit = UnitDefinition("ms", "Milliseconds", .time) { $0.dividing(by: kilo) }
let microsecondUnit = UnitDefinition("μs", "Microseconds", .time) { $0.dividing(by: mega) }
let nanosecondUnit = UnitDefinition("ns", "Nanoseconds", .time) { $0.dividing(by: giga) }
let minuteUnit = UnitDefinition("min", "Minutes", .time) { $0 * 60 }
let hourUnit = UnitDefinition("hr", "Hours", .time) { minuteUnit.standardize($0) * 60 }
let dayUnit = UnitDefinition("day", "Days", .time) { hourUnit.standardize($0) * 24 }
let yearUnit = UnitDefinition("yr", "Years", .time) { dayUnit.standardize($0) * BigDecimal("365.25") }
let weekUnit = UnitDefinition("wk", "Weeks", .time) { dayUnit.standardize($0) * 7 }
let fortnightUnit = UnitDefinition("fn", "Fortnight (14 days)", .time) { dayUnit.standardize($0) * 14 }
let monthUnit = UnitDefinition("mo", "Months", .time) { yearUnit.standardize($0).dividing(by: 12) }
let decadeUnit = UnitDefinition("dec", "Decades", .time) { yearUnit.standardize($0) * 10 }
let centuryUnit = UnitDefinition("cen", "Centuries", .time) { yearUnit.standardize($0) * 100 }

let timeUnits: [UnitDefinition] = [
    nanosecondUnit, microsecondUnit, millisecondUnit, secondUnit, minuteUnit, hourUnit,
    dayUnit, weekUnit, fortnightUnit, monthUnit, yearUnit, decadeUnit, centuryUnit
]

// MARK: - Volume

let literUnit = UnitDefinition("L", "Liters", .volume) { $0.dividing(by: 1_000) }
let deciliterUnit = UnitDefinition("dL", "Deciliters", .volume) { $0.dividing(by: 10_000) }
let cubicCentimeterUnit = UnitDefinition("CC/mL", "Centimeters cubed", .volume) { $0.dividing(by: mega) }
let cubicMillimeterUnit = UnitDefinition("mm³", "Millimeters cubed", .volume) { $0.dividing(by: giga) }
let cubicInchUnit = UnitDefinition("in³", "Inchs cubed", .volume) { inchUnit.standardize(1).pow(3) * $0 }
let cubicFootUnit = UnitDefinition("ft³", "Feet cubed", .volume) { footUnit.standardize(1).pow(3) * $0 }
let cubicYardUnit = UnitDefinition("yd³", "Yards cubed", .volume) { yardUnit.standardize(1).pow(3) * $0 }
let acreFootUnit = UnitDefinition("acre⋅ft", "Acre-feet", .volume) { cubicFootUnit.standardize($0) * 43_560 }
let gallonUnit = UnitDefinition("gal", "Gallons", .volume) { cubicInchUnit.standardize($0) * 231 }
let wetBarrelUnit = UnitDefinition("bbl (wet)", "Barrels (wet)", .volume) { gallonUnit.standardize($0) * BigDecimal("31.5") }
let wetQuartUnit = UnitDefinition("qt (wet)", "Quarts (wet)", .volume) { gallonUnit.standardize($0).dividing(by: 4) }
let wetPintUnit = UnitDefinition("pt (wet)", "Pints (wet)", .volume) { gallonUnit.standardize($0).dividing(by: 8) }
let cupUnit = UnitDefinition("cu", "Cups", .volume) { gallonUnit.standardize($0).dividing(by: 16) }
let fluidOunceUnit = UnitDefinition("fl oz", "Fluid ounces", .volume) { gallonUnit.standardize($0).dividing(by: 128) }
let tablespoonUnit = UnitDefinition("tbsp", "Tablespoons", .volume) { fluidOunceUnit.standardize($0).dividing(by: 2) }
let teaspoonUnit = UnitDefinition("tsp", "Teaspoons", .volume) { fluidOunceUnit.standardize($0).dividing(by: 6) }
let dryPintUnit = UnitDefinition("pt (dry)", "Pints (dry)", .volume) { cubicInchUnit.standardize($0) * BigDecimal("33.6003125") }
let dryQuartUnit = UnitDefinition("qt (dry)", "Quarts (dry)", .volume) { dryPintUnit.standardize($0) * 2 }
let peckUnit = UnitDefinition("pk", "Pecks", .volume) { dryQuartUnit.standardize($0) * 8 }
let bushelUnit = UnitDefinition("bu", "Bushel", .volume) { peckUnit.standardize($0) * 4 }
let dryBarrelUnit = UnitDefinition("bbl (dry)", "Barrels (dry)", .volume) { cubicInchUnit.standardize($0) * 7056 }

let volumeUnits: [UnitDefinition] = [
    cubicMeterUnit, literUnit, deciliterUnit, cubicCentimeterUnit, cubicMillimeterUnit,
    cubicInchUnit, cubicFootUnit, cubicYardUnit, acreFootUnit,
    gallonUnit, wetBarrelUnit, wetQuartUnit, wetPintUnit, cupUnit, fluidOunceUnit, tablespoonUnit, teaspoonUnit,
    dryPintUnit, dryQuartUnit, peckUnit, bushelUnit, dryBarrelUnit
]

// MARK: - Volumetric Flow Rates

let cubicMeterPerMinuteUnit = UnitDefinition("m³/min", "Meters cubed per minute", .volumetricFlow) { $0.dividing(by: 60) }
let cubicMeterPerHourUnit = UnitDefinition("m³/hr", "Meters cubed per hour", .volumetricFlow) { $0.dividing(by: 3600) }
let literPerSecondUnit = UnitDefinition("L/s", "Liters per second", .volumetricFlow) { $0.dividing(by: 1000) }
let literPerMinuteUnit = UnitDefinition("L/min", "Liters per minute", .volumetricFlow) { $0.dividing(by: 60_000) }
let literPerHourUnit = UnitDefinition("L/hr", "Liters per hour", .volumetricFlow) { $0.dividing(by: 3_600_000) }
let cubicFootPerSecondUnit = UnitDefinition("ft³/s", "Foots cubed per second", .volumetricFlow) { cubicFootUnit.standardize($0) }
let cubicFootPerMinuteUnit = UnitDefinition("ft³/min", "Foots cubed per minute", .volumetricFlow) { cubicFootUnit.standardize($0).dividing(by: 60) }
let cubicFootPerHourUnit = UnitDefinition("ft³/hr", "Foots cubed per hour", .volumetricFlow) { cubicFootUnit.standardize($0).dividing(by: 3600) }
let gallonPerMinuteUnit = UnitDefinition("gal/min", "Gallons per minute", .volumetricFlow) { gallonUnit.standardize($0).dividing(by: 60) }
let gallonPerHourUnit = UnitDefinition("gal/hr", "Gallons per hour", .volumetricFlow) { gallonUnit.standardize($0).dividing(by: 3600) }
let barrelPerHourUnit = UnitDefinition("bbl/hr", "Barrels per hour", .volumetricFlow) { wetBarrelUnit.standardize($0).dividing(by: 3600) }

let volumetricFlowUnits: [UnitDefinition] = [
    cubicMeterPerSecondUnit, cubicMeterPerMinuteUnit, cubicMeterPerHourUnit,
    literPerSecondUnit, literPerMinuteUnit, literPerHourUnit,
    cubicFootPerSecondUnit, cubicFootPerMinuteUnit, cubicFootPerHourUnit,
    gallonPerMinuteUnit, gallonPerHourUnit, barrelPerHourUnit
]
