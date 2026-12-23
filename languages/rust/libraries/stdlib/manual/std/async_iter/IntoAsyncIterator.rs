use std::async_iter::IntoAsyncIterator;

/// Converts something into an async iterator
impl IntoAsyncIterator {

  /// Converts self into an async iterator
  pub fn into_async_iter(self) -> Self::IntoAsyncIter { unimplemented!() }

}
