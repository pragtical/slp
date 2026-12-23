use std::ops::IntoBounds;

/// Used to convert a range into start and end bounds, consuming the range by value.
impl IntoBounds {

  /// Compute the intersection of self and other.
  pub fn intersect(self, other: R) -> (Bound<T>, Bound<T>)where Self: Sized, T: Ord, R: IntoBounds<T>, { unimplemented!() }

  /// Convert this range into the start and end bounds. Returns (start_bound, end_bound).
  pub fn into_bounds(self) -> (Bound<T>, Bound<T>) { unimplemented!() }

}
