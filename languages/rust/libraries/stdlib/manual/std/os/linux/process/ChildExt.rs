use std::os::linux::process::ChildExt;

/// Os-specific extensions for Child
impl ChildExt {

  /// Returns the PidFd created for this Child, if available. Otherwise self is returned.
  pub fn into_pidfd(self) -> Result<PidFd, Self>where Self: Sized, { unimplemented!() }

  /// Obtains a reference to the PidFd created for this Child, if available.
  pub fn pidfd(&self) -> Result<&PidFd> { unimplemented!() }

}
