use std::simd::StdFloat;

/// This trait provides a possibly-temporary implementation of float functions that may, in the absence of hardware support, canonicalize to calling an operating system’s math.h dynamically-loaded library (also known as a shared object). As these conditionally require runtime support, they should only appear in binaries built assuming OS support: std.
impl StdFloat {

  /// Returns the smallest integer greater than or equal to each element.
  pub fn ceil(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the cosine of the value in the equivalently-indexed element in self.
  pub fn cos(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the exponential (base e) of the value in the equivalently-indexed element in self.
  pub fn exp(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the exponential (base 2) of the value in the equivalently-indexed element in self.
  pub fn exp2(self) -> Self { unimplemented!() }

  /// Returns the largest integer value less than or equal to each element.
  pub fn floor(self) -> Self { unimplemented!() }

  /// Returns the floating point’s fractional value, with its integer part removed.
  pub fn fract(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the natural logarithm of the value in the equivalently-indexed element in self.
  pub fn ln(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the logarithm with respect to an arbitrary in the equivalently-indexed elements in self and base.
  pub fn log(self, base: Self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the base-10 logarithm of the value in the equivalently-indexed element in self.
  pub fn log10(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the base-2 logarithm of the value in the equivalently-indexed element in self.
  pub fn log2(self) -> Self { unimplemented!() }

  /// Elementwise fused multiply-add. Computes (self * a) + b with only one rounding error, yielding a more accurate result than an unfused multiply-add.
  pub fn mul_add(self, a: Self, b: Self) -> Self { unimplemented!() }

  /// Rounds to the nearest integer value. Ties round toward zero.
  pub fn round(self) -> Self { unimplemented!() }

  /// Rounds each element to the nearest integer-valued float. Ties are resolved by rounding to the number with an even least significant digit.
  pub fn round_ties_even(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the sine of the value in the equivalently-indexed element in self.
  pub fn sin(self) -> Self { unimplemented!() }

  /// Produces a vector where every element has the square root value of the equivalently-indexed element in self
  pub fn sqrt(self) -> Self { unimplemented!() }

  /// Returns the floating point’s integer value, with its fractional part removed.
  pub fn trunc(self) -> Self { unimplemented!() }

}
