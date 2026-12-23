use std::io::prelude::Seek;

/// The Seek trait provides a cursor which can be moved within a stream of bytes.
impl Seek {

  /// Rewind to the beginning of a stream.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Seek to an offset, in bytes, in a stream.
  pub fn seek(&mut self, pos: SeekFrom) -> Result<u64, Error> { unimplemented!() }

  /// Seeks relative to the current position.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Returns the length of this stream (in bytes).
  pub fn stream_len(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Returns the current seek position from the start of the stream.
  pub fn stream_position(&mut self) -> Result<u64, Error> { unimplemented!() }

}
