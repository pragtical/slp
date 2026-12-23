use std::cmp::Ord;

/// Derive macro generating an impl of the trait Ord. The behavior of this macro is described in detail here.
impl Ord {

  /// Restrict a value to a certain interval.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Restrict a value to a certain range.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// This method returns an Ordering between self and other.
  pub fn cmp(&self, other: &Self) -> Ordering { unimplemented!() }

  /// Compares and returns the maximum of two values.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Compares and returns the minimum of two values.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

}
