use std::os::unix::fs::FileTypeExt;

/// Unix-specific extensions for fs::FileType.
impl FileTypeExt {

  /// Returns true if this file type is a block device.
  pub fn is_block_device(&self) -> bool { unimplemented!() }

  /// Returns true if this file type is a char device.
  pub fn is_char_device(&self) -> bool { unimplemented!() }

  /// Returns true if this file type is a fifo.
  pub fn is_fifo(&self) -> bool { unimplemented!() }

  /// Returns true if this file type is a socket.
  pub fn is_socket(&self) -> bool { unimplemented!() }

}
