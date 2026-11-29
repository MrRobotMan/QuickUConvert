import Foundation

/// Ported from Exceptions.kt.
struct IllegalConversionError: Error, LocalizedError {
    let message: String
    var errorDescription: String? { message }
}
