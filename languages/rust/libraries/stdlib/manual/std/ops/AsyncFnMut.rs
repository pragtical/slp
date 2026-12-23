use std::ops::AsyncFnMut;

/// An async-aware version of the FnMut trait.
impl AsyncFnMut {

  /// Call the AsyncFnMut, returning a future which may borrow from the called closure.
  pub fn async_call_mut( &mut self, args: Args, ) -> Self::CallRefFuture<'_> { unimplemented!() }

}
