use std::os::wasi::fs::FileExt;

/// WASI-specific extensions to File.
impl FileExt {

  /// Reads a number of bytes starting from a given offset.
  pub fn read_at(&self, buf: &mut [u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Reads some bytes starting from a given offset into the buffer.
  pub fn read_buf_at(&self, buf: BorrowedCursor<'_, u8>, offset: u64) -> Result<()> { unimplemented!() }

  /// Reads the exact number of byte required to fill buf from the given offset.
  pub fn read_exact_at(&self, buf: &mut [u8], offset: u64) -> Result<()> { unimplemented!() }

  /// Reads a number of bytes starting from a given offset.
  pub fn read_vectored_at( &self, bufs: &mut [IoSliceMut<'_>], offset: u64, ) -> Result<usize> { unimplemented!() }

  /// Attempts to write an entire buffer starting from a given offset.
  pub fn write_all_at(&self, buf: &[u8], offset: u64) -> Result<()> { unimplemented!() }

  /// Writes a number of bytes starting from a given offset.
  pub fn write_at(&self, buf: &[u8], offset: u64) -> Result<usize> { unimplemented!() }

  /// Writes a number of bytes starting from a given offset.
  pub fn write_vectored_at(&self, bufs: &[IoSlice<'_>], offset: u64) -> Result<usize> { unimplemented!() }

}
