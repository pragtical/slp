use std::simd::cmp::SimdOrd;

/// Parallel Ord.
impl SimdOrd {

  /// Restrict each element to a certain interval.
  pub fn simd_clamp(self, min: Self, max: Self) -> Self { unimplemented!() }

  /// Returns the element-wise maximum with other.
  pub fn simd_max(self, other: Self) -> Self { unimplemented!() }

  /// Returns the element-wise minimum with other.
  pub fn simd_min(self, other: Self) -> Self { unimplemented!() }

}
