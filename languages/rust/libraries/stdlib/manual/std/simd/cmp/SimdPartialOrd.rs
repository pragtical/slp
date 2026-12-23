use std::simd::cmp::SimdPartialOrd;

/// Parallel PartialOrd.
impl SimdPartialOrd {

  /// Test if each element is greater than or equal to the corresponding element in other.
  pub fn simd_ge(self, other: Self) -> Self::Mask { unimplemented!() }

  /// Test if each element is greater than the corresponding element in other.
  pub fn simd_gt(self, other: Self) -> Self::Mask { unimplemented!() }

  /// Test if each element is less than or equal to the corresponding element in other.
  pub fn simd_le(self, other: Self) -> Self::Mask { unimplemented!() }

  /// Test if each element is less than the corresponding element in other.
  pub fn simd_lt(self, other: Self) -> Self::Mask { unimplemented!() }

}
