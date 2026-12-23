use std::simd::num::SimdFloat;

/// Operations on SIMD vectors of floats.
impl SimdFloat {

  /// Produces a vector where every element has the absolute value of the equivalently-indexed element in self.
  pub fn abs(self) -> Self { unimplemented!() }

  /// Performs elementwise conversion of this vector’s elements to another SIMD-valid type.
  pub fn cast(self) -> Self::Cast<T>where T: SimdCast, { unimplemented!() }

  /// Returns each element with the magnitude of self and the sign of sign.
  pub fn copysign(self, sign: Self) -> Self { unimplemented!() }

  /// Raw transmutation from an unsigned integer vector type with the same size and number of elements.
  pub fn from_bits(bits: Self::Bits) -> Self { unimplemented!() }

  /// Returns true for each element if its value is neither infinite nor NaN.
  pub fn is_finite(self) -> Self::Mask { unimplemented!() }

  /// Returns true for each element if its value is positive infinity or negative infinity.
  pub fn is_infinite(self) -> Self::Mask { unimplemented!() }

  /// Returns true for each element if its value is NaN.
  pub fn is_nan(self) -> Self::Mask { unimplemented!() }

  /// Returns true for each element if its value is neither zero, infinite, subnormal, nor NaN.
  pub fn is_normal(self) -> Self::Mask { unimplemented!() }

  /// Returns true for each element if it has a negative sign, including -0.0, NaNs with negative sign bit and negative infinity.
  pub fn is_sign_negative(self) -> Self::Mask { unimplemented!() }

  /// Returns true for each element if it has a positive sign, including +0.0, NaNs with positive sign bit and positive infinity.
  pub fn is_sign_positive(self) -> Self::Mask { unimplemented!() }

  /// Returns true for each element if its value is subnormal.
  pub fn is_subnormal(self) -> Self::Mask { unimplemented!() }

  /// Takes the reciprocal (inverse) of each element, 1/x.
  pub fn recip(self) -> Self { unimplemented!() }

  /// Returns the maximum element in the vector.
  pub fn reduce_max(self) -> Self::Scalar { unimplemented!() }

  /// Returns the minimum element in the vector.
  pub fn reduce_min(self) -> Self::Scalar { unimplemented!() }

  /// Reducing multiply. Returns the product of the elements of the vector.
  pub fn reduce_product(self) -> Self::Scalar { unimplemented!() }

  /// Returns the sum of the elements of the vector.
  pub fn reduce_sum(self) -> Self::Scalar { unimplemented!() }

  /// Replaces each element with a number that represents its sign.
  pub fn signum(self) -> Self { unimplemented!() }

  /// Restrict each element to a certain interval unless it is NaN.
  pub fn simd_clamp(self, min: Self, max: Self) -> Self { unimplemented!() }

  /// Returns the maximum of each element.
  pub fn simd_max(self, other: Self) -> Self { unimplemented!() }

  /// Returns the minimum of each element.
  pub fn simd_min(self, other: Self) -> Self { unimplemented!() }

  /// Raw transmutation to an unsigned integer vector type with the same size and number of elements.
  pub fn to_bits(self) -> Self::Bits { unimplemented!() }

  /// Converts each element from radians to degrees.
  pub fn to_degrees(self) -> Self { unimplemented!() }

  /// Rounds toward zero and converts to the same-width integer type, assuming that the value is finite and fits in that type.
  pub fn to_int_unchecked(self) -> Self::Cast<I>where I: SimdCast, Self::Scalar: FloatToInt<I>, { unimplemented!() }

  /// Converts each element from degrees to radians.
  pub fn to_radians(self) -> Self { unimplemented!() }

}
