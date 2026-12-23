use std::iter::ExactSizeIterator;

/// An iterator that knows its exact length.
impl ExactSizeIterator {

  /// Returns true if the iterator is empty.
  pub fn is_empty(&self) -> bool { unimplemented!() }

  /// Returns the exact remaining length of the iterator.
  pub fn len(&self) -> usize { unimplemented!() }

}
