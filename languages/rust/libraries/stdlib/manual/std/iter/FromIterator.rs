use std::iter::FromIterator;

/// Conversion from an Iterator.
impl FromIterator {

  /// Creates a value from an iterator.
  pub fn from_iter(iter: I) -> Selfwhere I: IntoIterator<Item = T>, { unimplemented!() }

}
