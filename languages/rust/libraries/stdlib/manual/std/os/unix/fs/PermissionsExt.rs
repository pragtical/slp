use std::os::unix::fs::PermissionsExt;

/// Unix-specific extensions to fs::Permissions.
impl PermissionsExt {

  /// Creates a new instance from the given mode permission bits.
  pub fn from_mode(mode: u32) -> Self { unimplemented!() }

  /// Returns the mode permission bits
  pub fn mode(&self) -> u32 { unimplemented!() }

  /// Sets the mode permission bits.
  pub fn set_mode(&mut self, mode: u32) -> () { unimplemented!() }

}
