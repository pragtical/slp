use std::os::wasi::fs::OpenOptionsExt;

/// WASI-specific extensions to OpenOptions.
impl OpenOptionsExt {

  /// Pass custom flags to the flags argument of open.
  pub fn custom_flags(&mut self, flags: i32) -> &mut Self { unimplemented!() }

}
