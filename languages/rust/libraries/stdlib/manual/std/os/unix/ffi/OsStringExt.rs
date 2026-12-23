use std::os::unix::ffi::OsStringExt;

/// Platform-specific extensions to OsString.
impl OsStringExt {

  /// Creates an OsString from a byte vector.
  pub fn from_vec(vec: Vec<u8>) -> Self { unimplemented!() }

  /// Yields the underlying byte vector of this OsString.
  pub fn into_vec(self) -> Vec<u8> ⓘ { unimplemented!() }

}
