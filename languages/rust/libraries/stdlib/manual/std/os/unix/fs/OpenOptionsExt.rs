use std::os::unix::fs::OpenOptionsExt;

/// Unix-specific extensions to fs::OpenOptions.
impl OpenOptionsExt {

  /// Pass custom flags to the flags argument of open.
  pub fn custom_flags(&mut self, flags: i32) -> &mut Self { unimplemented!() }

  /// Sets the mode bits that a new file will be created with.
  pub fn mode(&mut self, mode: u32) -> &mut Self { unimplemented!() }

}
