use std::async_iter::AsyncIterator;

/// A trait for dealing with asynchronous iterators.
impl AsyncIterator {

  /// Attempts to pull out the next value of this async iterator, registering the current task for wakeup if the value is not yet available, and returning None if the async iterator is exhausted.
  pub fn poll_next( self: Pin<&mut Self>, cx: &mut Context<'_>, ) -> Poll<Option<Self::Item>> { unimplemented!() }

  /// Returns the bounds on the remaining length of the async iterator.
  pub fn size_hint(&self) -> (usize, Option<usize>) { unimplemented!() }

}
