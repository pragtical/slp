use std::ops::RangeBounds;

/// RangeBounds is implemented by Rust’s built-in range types, produced by range syntax like .., a.., ..b, ..=c, d..e, or f..=g.
impl RangeBounds {

  /// Returns true if item is contained in the range.
  pub fn contains(&self, item: &U) -> boolwhere T: PartialOrd<U>, U: PartialOrd<T> + ?Sized, { unimplemented!() }

  /// End index bound.
  pub fn end_bound(&self) -> Bound<&T> { unimplemented!() }

  /// Returns true if the range contains no items. One-sided ranges (RangeFrom, etc) always return false.
  pub fn is_empty(&self) -> boolwhere T: PartialOrd, { unimplemented!() }

  /// Start index bound.
  pub fn start_bound(&self) -> Bound<&T> { unimplemented!() }

}
