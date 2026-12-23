use std::ops::Coroutine;

/// The trait implemented by builtin coroutine types.
impl Coroutine {

  /// Resumes the execution of this coroutine.
  pub fn resume( self: Pin<&mut Self>, arg: R, ) -> CoroutineState<Self::Yield, Self::Return> { unimplemented!() }

}
