use std::simd::num::SimdInt;

/// Operations on SIMD vectors of signed integers.
impl SimdInt {

  /// Lanewise absolute value, implemented in Rust. Every element becomes its absolute value.
  pub fn abs(self) -> Self { unimplemented!() }

  /// Lanewise absolute difference. Every element becomes the absolute difference of self and second.
  pub fn abs_diff(self, second: Self) -> Self::Unsigned { unimplemented!() }

  /// Performs elementwise conversion of this vector’s elements to another SIMD-valid type.
  pub fn cast(self) -> Self::Cast<T>where T: SimdCast, { unimplemented!() }

  /// Returns the number of ones in the binary representation of each element.
  pub fn count_ones(self) -> Self::Unsigned { unimplemented!() }

  /// Returns the number of zeros in the binary representation of each element.
  pub fn count_zeros(self) -> Self::Unsigned { unimplemented!() }

  /// Returns true for each negative element and false if it is zero or positive.
  pub fn is_negative(self) -> Self::Mask { unimplemented!() }

  /// Returns true for each positive element and false if it is zero or negative.
  pub fn is_positive(self) -> Self::Mask { unimplemented!() }

  /// Returns the number of leading ones in the binary representation of each element.
  pub fn leading_ones(self) -> Self::Unsigned { unimplemented!() }

  /// Returns the number of leading zeros in the binary representation of each element.
  pub fn leading_zeros(self) -> Self::Unsigned { unimplemented!() }

  /// Returns the cumulative bitwise “and” across the elements of the vector.
  pub fn reduce_and(self) -> Self::Scalar { unimplemented!() }

  /// Returns the maximum element in the vector.
  pub fn reduce_max(self) -> Self::Scalar { unimplemented!() }

  /// Returns the minimum element in the vector.
  pub fn reduce_min(self) -> Self::Scalar { unimplemented!() }

  /// Returns the cumulative bitwise “or” across the elements of the vector.
  pub fn reduce_or(self) -> Self::Scalar { unimplemented!() }

  /// Returns the product of the elements of the vector, with wrapping multiplication.
  pub fn reduce_product(self) -> Self::Scalar { unimplemented!() }

  /// Returns the sum of the elements of the vector, with wrapping addition.
  pub fn reduce_sum(self) -> Self::Scalar { unimplemented!() }

  /// Returns the cumulative bitwise “xor” across the elements of the vector.
  pub fn reduce_xor(self) -> Self::Scalar { unimplemented!() }

  /// Reverses the order of bits in each elemnent. The least significant bit becomes the most significant bit, second least-significant bit becomes second most-significant bit, etc.
  pub fn reverse_bits(self) -> Self { unimplemented!() }

  /// Lanewise saturating absolute value, implemented in Rust. As abs(), except the MIN value becomes MAX instead of itself.
  pub fn saturating_abs(self) -> Self { unimplemented!() }

  /// Lanewise saturating add.
  pub fn saturating_add(self, second: Self) -> Self { unimplemented!() }

  /// Lanewise saturating negation, implemented in Rust. As neg(), except the MIN value becomes MAX instead of itself.
  pub fn saturating_neg(self) -> Self { unimplemented!() }

  /// Lanewise saturating subtract.
  pub fn saturating_sub(self, second: Self) -> Self { unimplemented!() }

  /// Returns numbers representing the sign of each element.
  pub fn signum(self) -> Self { unimplemented!() }

  /// Reverses the byte order of each element.
  pub fn swap_bytes(self) -> Self { unimplemented!() }

  /// Returns the number of trailing ones in the binary representation of each element.
  pub fn trailing_ones(self) -> Self::Unsigned { unimplemented!() }

  /// Returns the number of trailing zeros in the binary representation of each element.
  pub fn trailing_zeros(self) -> Self::Unsigned { unimplemented!() }

}
