use std::os::windows::fs::FileExt;

/// Windows-specific extensions to fs::File.
impl FileExt {

  /// Seeks to a given position and reads a number of bytes.
  pub fn seek_read(&self, buf: &mut [u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Seeks to a given position and reads some bytes into the buffer.
  pub fn seek_read_buf(&self, buf: BorrowedCursor<'_, u8>, offset: u64) -> Result<()> { unimplemented!() }

  /// Seeks to a given position and reads the exact number of bytes required to fill buf.
  pub fn seek_read_exact(&self, buf: &mut [u8], offset: u64) -> Result<()> { unimplemented!() }

  /// Seeks to a given position and writes a number of bytes.
  pub fn seek_write(&self, buf: &[u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Seeks to a given position and attempts to write an entire buffer.
  pub fn seek_write_all(&self, buf: &[u8], offset: u64) -> Result<()> { unimplemented!() }

}
