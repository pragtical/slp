use std::ops::AsyncFnOnce;

/// An async-aware version of the FnOnce trait.
impl AsyncFnOnce {

  /// Call the AsyncFnOnce, returning a future which may move out of the called closure.
  pub fn async_call_once( self, args: Args, ) -> Self::CallOnceFuture { unimplemented!() }

}
