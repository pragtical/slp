use std::ops::FnOnce;

/// The version of the call operator that takes a by-value receiver.
impl FnOnce {

  /// Performs the call operation.
  pub fn call_once(self, args: Args) -> Self::Output { unimplemented!() }

}
