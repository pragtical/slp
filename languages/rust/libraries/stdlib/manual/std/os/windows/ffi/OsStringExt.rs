use std::os::windows::ffi::OsStringExt;

/// Windows-specific extensions to OsString.
impl OsStringExt {

  /// Creates an OsString from a potentially ill-formed UTF-16 slice of 16-bit code units.
  pub fn from_wide(wide: &[u16]) -> Self { unimplemented!() }

}
