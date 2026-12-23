// `math.fractions` provides exact rational arithmetic.
module fractions

  // f64 converts the Fraction to 64-bit floating point.
  pub fn (s Fraction) f64() f64

  // negate returns the additive inverse of the Fraction.
  pub fn (s Fraction) negate() Fraction

  // reciprocal returns the reciprocal of the Fraction.
  pub fn (s Fraction) reciprocal() Fraction

  // reduce returns the Fraction reduced to lowest terms.
  pub fn (s Fraction) reduce() Fraction

  // str returns the fraction in `n/d` form.
  pub fn (s Fraction) str() string

  // f64 converts the Rational to 64-bit floating point.
  pub fn (s Rational) f64() f64

  // negate returns the additive inverse of the Rational.
  pub fn (s Rational) negate() Rational[T]

  // reciprocal returns the reciprocal of the Rational.
  pub fn (s Rational) reciprocal() Rational[T]

  // reduce returns the Rational reduced to lowest terms.
  pub fn (s Rational) reduce() Rational[T]

  // str returns the fraction in `n/d` form.
  pub fn (s Rational) str() string

  // approximate returns a Fraction that approcimates the given value to
  // within the default epsilon value (1.0e-4). This means the result will
  // be accurate to 3 places after the decimal.
  pub fn approximate(val f64) Fraction

  // approximate_with_eps returns a Fraction
  pub fn approximate_with_eps(val f64, eps f64) Fraction

  // big_fraction creates a `math.big.Integer`-backed Rational.
  //
  // The denominator must be non-zero. Negative denominators are normalized so
  // that the stored denominator is always positive.
  pub fn big_fraction(n big.Integer, d big.Integer) Rational[big.Integer]

  // fraction creates an `i64`-backed Fraction.
  //
  // The denominator must be non-zero. Negative denominators are normalized so
  // that the stored denominator is always positive.
  pub fn fraction(n i64, d i64) Fraction

  // rational creates a Rational backed by the concrete numeric type `T`.
  //
  // Fractions created this way are not reduced automatically, but `is_reduced`
  // reflects whether the input was already in lowest terms.
  pub fn rational(n T, d T) Rational[T]

  // Fraction stores a numerator and denominator using the existing `i64` backend.
  pub struct Fraction {
  pub:
    // D of `Fraction`. Returned by `fractions.approximate()` and `fractions.approximate_with_eps()`.
    d i64
    // Whether `Fraction` is reduced. Returned by `fractions.approximate()` and `fractions.approximate_with_eps()`.
    is_reduced bool
    // N of `Fraction`. Returned by `fractions.approximate()` and `fractions.approximate_with_eps()`.
    n i64
  }

  // Rational stores a numerator and denominator using the backend type `T`.
  //
  // Supported backend types are signed builtin integers and `math.big.Integer`.
  pub struct Rational {
  pub:
    // Denominator of the fraction. It must be nonzero for a finite rational value.
    d T
    // Whether `Rational` is reduced. Used by `negate()` and `reduce()`.
    is_reduced bool
    // Numerator of the fraction. Combine it with `d` to recover the represented ratio.
    n T
  }
