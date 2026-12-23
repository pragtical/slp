use std::future::Future;

/// A future represents an asynchronous computation, commonly obtained by use of async.
impl Future {

  /// Use `std::future::Future::poll(self: Pin<&mut Self>, cx: &mut Context<'_>)` to obtain `Poll<Self::Output>`.
  pub fn poll(self: Pin<&mut Self>, cx: &mut Context<'_>) -> Poll<Self::Output> { unimplemented!() }

}
