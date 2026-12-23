use std::iter::Extend;

/// Extend a collection with the contents of an iterator.
impl Extend {

  /// Extends a collection with the contents of an iterator.
  pub fn extend(&mut self, iter: I) -> () { unimplemented!() }

  /// Extends a collection with exactly one element.
  pub fn extend_one(&mut self, item: T) -> () { unimplemented!() }

  /// Reserves capacity in a collection for the given number of additional elements.
  pub fn extend_reserve(&mut self, additional: usize) -> () { unimplemented!() }

}
