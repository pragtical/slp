use std::iter::DoubleEndedIterator;

/// An iterator able to yield elements from both ends.
impl DoubleEndedIterator {

  /// Advances the iterator from the back by n elements.
  pub fn advance_back_by(&mut self, n: usize) -> Result<(), NonZero<usize>> { unimplemented!() }

  /// Removes and returns an element from the end of the iterator.
  pub fn next_back(&mut self) -> Option<Self::Item> { unimplemented!() }

  /// Advances from the back of the iterator and returns an array containing the next N values in sequence.
  pub fn next_chunk_back( &mut self, ) -> Result<[Self::Item { unimplemented!() }

  /// Returns the nth element from the end of the iterator.
  pub fn nth_back(&mut self, n: usize) -> Option<Self::Item> { unimplemented!() }

  /// Searches for an element of an iterator from the back that satisfies a predicate.
  pub fn rfind(&mut self, predicate: P) -> Option<Self::Item>where Self: Sized, P: FnMut(&Self::Item) -> bool, { unimplemented!() }

  /// An iterator method that reduces the iterator’s elements to a single, final value, starting from the back.
  pub fn rfold(self, init: B, f: F) -> Bwhere Self: Sized, F: FnMut(B, Self::Item) -> B, { unimplemented!() }

  /// This is the reverse version of Iterator::try_fold(): it takes elements starting from the back of the iterator.
  pub fn try_rfold(&mut self, init: B, f: F) -> Rwhere Self: Sized, F: FnMut(B, Self::Item) -> R, R: Try<Output = B>, { unimplemented!() }

}
