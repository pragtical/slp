use std::os::windows::fs::OpenOptionsExt2;

/// If set to true, prevent the “last access time” of the file from being changed.
impl OpenOptionsExt2 {

  /// If set to true, prevent the “last access time” of the file from being changed.
  pub fn freeze_last_access_time(&mut self, freeze: bool) -> &mut Self { unimplemented!() }

  /// If set to true, prevent the “last write time” of the file from being changed.
  pub fn freeze_last_write_time(&mut self, freeze: bool) -> &mut Self { unimplemented!() }

}
