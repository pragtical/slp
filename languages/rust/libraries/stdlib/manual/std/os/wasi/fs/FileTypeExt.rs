use std::os::wasi::fs::FileTypeExt;

/// WASI-specific extensions for fs::FileType.
impl FileTypeExt {

  /// Returns true if this file type is a block device.
  pub fn is_block_device(&self) -> bool { unimplemented!() }

  /// Returns true if this file type is a character device.
  pub fn is_char_device(&self) -> bool { unimplemented!() }

  /// Returns true if this file type is any type of socket.
  pub fn is_socket(&self) -> bool { unimplemented!() }

}
