use std::ops::FnMut;

/// The version of the call operator that takes a mutable receiver.
impl FnMut {

  /// Performs the call operation.
  pub fn call_mut(&mut self, args: Args) -> Self::Output { unimplemented!() }

}
