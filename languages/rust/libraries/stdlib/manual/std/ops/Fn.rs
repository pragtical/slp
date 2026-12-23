use std::ops::Fn;

/// The version of the call operator that takes an immutable receiver.
impl Fn {

  /// Performs the call operation.
  pub fn call(&self, args: Args) -> Self::Output { unimplemented!() }

}
