use std::os::unix::ffi::OsStrExt;

/// Platform-specific extensions to OsStr.
impl OsStrExt {

  /// Gets the underlying byte view of the OsStr slice.
  pub fn as_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Creates an OsStr from a byte slice.
  pub fn from_bytes(slice: &[u8]) -> &Self { unimplemented!() }

}
