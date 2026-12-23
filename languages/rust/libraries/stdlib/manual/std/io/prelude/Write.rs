use std::io::prelude::Write;

/// A trait for objects which are byte-oriented sinks.
impl Write {

  /// Creates a “by reference” adapter for this instance of Write.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Flushes this output stream, ensuring that all intermediately buffered contents reach their destination.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Determines if this Writer has an efficient write_vectored implementation.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Writes a buffer into this writer, returning how many bytes were written.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Attempts to write an entire buffer into this writer.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Attempts to write multiple buffers into this writer.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Writes a formatted string into this writer, returning any error encountered.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Like write, except that it writes from a slice of buffers.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

}
