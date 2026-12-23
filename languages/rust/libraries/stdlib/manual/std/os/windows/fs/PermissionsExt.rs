use std::os::windows::fs::PermissionsExt;

/// Windows-specific extensions to fs::Permissions. This extension trait provides extra utilities to shows what Windows file attributes are enabled in Permissions and to manually set file attributes on Permissions.
impl PermissionsExt {

  /// Returns the file attribute bits.
  pub fn file_attributes(&self) -> u32 { unimplemented!() }

  /// Creates a new instance from the given file attribute bits.
  pub fn from_file_attributes(mask: u32) -> Self { unimplemented!() }

  /// Sets the file attribute bits.
  pub fn set_file_attributes(&mut self, mask: u32) -> () { unimplemented!() }

}
