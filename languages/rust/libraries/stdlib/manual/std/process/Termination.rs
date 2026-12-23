use std::process::Termination;

/// A trait for implementing arbitrary return types in the main function.
impl Termination {

  /// Is called to get the representation of the value as status code. This status code is returned to the operating system.
  pub fn report(self) -> ExitCode { unimplemented!() }

}
