use std::io::prelude::Read;

/// The Read trait allows for reading bytes from a source.
impl Read {

  /// Creates a “by reference” adapter for this instance of Read.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Transforms this Read instance to an Iterator over its bytes.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Creates an adapter which will chain this stream with another.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Determines if this Reader has an efficient read_vectored implementation.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Pull some bytes from this source into the specified buffer, returning how many bytes were read.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize, Error> { unimplemented!() }

  /// Read and return a fixed array of bytes from this source.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Read and return a type (e.g. an integer) in big-endian order.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Pull some bytes from this source into the specified buffer.
  pub fn read_buf(&mut self, buf: BorrowedCursor<'_, u8>) -> Result<(), Error> { unimplemented!() }

  /// Reads the exact number of bytes required to fill cursor.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Reads the exact number of bytes required to fill buf.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Read and return a type (e.g. an integer) in little-endian order.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Reads all bytes until EOF in this source, placing them into buf.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Reads all bytes until EOF in this source, appending them to buf.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Like read, except that it reads into a slice of buffers.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Creates an adapter which will read at most limit bytes from it.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

}
