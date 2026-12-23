use std::io::prelude::BufRead;

/// A BufRead is a type of Reader which has an internal buffer, allowing it to perform extra ways of reading.
impl BufRead {

  /// Marks the given amount of additional bytes from the internal buffer as having been read. Subsequent calls to read only return bytes that have not been marked as read.
  pub fn consume(&mut self, amount: usize) -> () { unimplemented!() }

  /// Returns the contents of the internal buffer, filling it with more data, via Read methods, if empty.
  pub fn fill_buf(&mut self) -> Result<&[u8], Error> { unimplemented!() }

  /// Checks if there is any data left to be read.
  pub fn has_data_left(&mut self) -> Result<bool, Error> { unimplemented!() }

  /// Returns an iterator over the lines of this reader.
  pub fn lines(self) -> Lines<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Reads all bytes until a newline (the 0xA byte) is reached, and append them to the provided String buffer.
  pub fn read_line(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Reads all bytes into buf until the delimiter byte or EOF is reached.
  pub fn read_until(&mut self, byte: u8, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Skips all bytes until the delimiter byte or EOF is reached.
  pub fn skip_until(&mut self, byte: u8) -> Result<usize, Error> { unimplemented!() }

  /// Returns an iterator over the contents of this reader split on the byte byte.
  pub fn split(self, byte: u8) -> Split<Self> ⓘwhere Self: Sized, { unimplemented!() }

}
