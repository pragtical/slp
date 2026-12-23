use std::ops::AsyncFn;

/// An async-aware version of the Fn trait.
impl AsyncFn {

  /// Call the AsyncFn, returning a future which may borrow from the called closure.
  pub fn async_call( &self, args: Args, ) -> Self::CallRefFuture<'_> { unimplemented!() }

}
