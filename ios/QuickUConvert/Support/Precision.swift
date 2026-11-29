import BigDecimal

/// High-precision rounding context used wherever a division might not
/// terminate exactly, mirroring the large `MathContext`s the Android app
/// uses (`MathContext(512, HALF_EVEN)` / `MathContext(1024, HALF_EVEN)`).
/// 100 significant digits is far beyond anything a unit converter needs to
/// display, while keeping arithmetic fast.
let highPrecision = Rounding(.toNearestOrEven, 100)

extension BigDecimal {
    /// Divides, returning the exact quotient when it terminates and a
    /// `highPrecision`-rounded value otherwise.
    ///
    /// `BigDecimal`'s own `/` operator performs *truncating integer*
    /// division (not decimal division), and `divide(_:)` with no rounding
    /// context yields NaN for a non-terminating quotient. The Android app's
    /// Kotlin equivalent (plain `/`, which maps to `divide(other)` with no
    /// `MathContext`) throws `ArithmeticException` in that same case,
    /// including on division by zero — a latent crash this port avoids by
    /// always falling back to `highPrecision` instead of ever producing NaN.
    func dividing(by other: BigDecimal) -> BigDecimal {
        // Defense in depth: callers that can legitimately hit a zero
        // divisor (the generic linear-category inversion in
        // `UnitDefinition.convertTo`) already guard for it upstream, but
        // guarding here too means this helper can never crash or hang.
        if other == 0 { return 0 }
        let exact = self.divide(other)
        return exact.isNaN ? self.divide(other, highPrecision) : exact
    }
}
