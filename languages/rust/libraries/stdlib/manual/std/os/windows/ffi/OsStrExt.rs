use std::os::windows::ffi::OsStrExt;

/// Windows-specific extensions to OsStr.
impl OsStrExt {

  /// Re-encodes an OsStr as a wide character sequence, i.e., potentially ill-formed UTF-16.
  pub fn encode_wide(&self) -> EncodeWide<'_> ⓘ { unimplemented!() }

}
