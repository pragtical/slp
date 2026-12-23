use std::simd::cmp::SimdPartialEq;

/// Parallel PartialEq.
impl SimdPartialEq {

  /// Test if each element is equal to the corresponding element in other.
  pub fn simd_eq(self, other: Self) -> Self::Mask { unimplemented!() }

  /// Test if each element is not equal to the corresponding element in other.
  pub fn simd_ne(self, other: Self) -> Self::Mask { unimplemented!() }

}
