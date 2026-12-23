use std::io::BufReader;

/// The BufReader<R> struct adds buffering to any reader.
impl BufReader {

  /// Use `std::io::BufReader::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::BufReader::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a reference to the internally buffered data.
  pub fn buffer(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::io::BufReader::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::BufReader::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Returns the number of bytes the internal buffer can hold at once.
  pub fn capacity(&self) -> usize { unimplemented!() }

  /// Use `std::io::BufReader::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Use `std::io::BufReader::consume(&mut self, amt: usize)` to obtain `()`.
  pub fn consume(&mut self, amt: usize) -> () { unimplemented!() }

  /// Use `std::io::BufReader::fill_buf(&mut self)` to obtain `Result<&[u8], Error>`.
  pub fn fill_buf(&mut self) -> Result<&[u8], Error> { unimplemented!() }

  /// Use `std::io::BufReader::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a mutable reference to the underlying reader.
  pub fn get_mut(&mut self) -> &mut R { unimplemented!() }

  /// Gets a reference to the underlying reader.
  pub fn get_ref(&self) -> &R { unimplemented!() }

  /// Use `std::io::BufReader::has_data_left(&mut self)` to obtain `Result<bool, Error>`.
  pub fn has_data_left(&mut self) -> Result<bool, Error> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Unwraps this BufReader<R>, returning the underlying reader.
  pub fn into_inner(self) -> Rwhere R: Sized, { unimplemented!() }

  /// Use `std::io::BufReader::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::io::BufReader::lines(self)` to obtain `Lines<Self> ⓘwhere Self: Sized,`.
  pub fn lines(self) -> Lines<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Creates a new BufReader<R> with a default buffer capacity. The default is currently 8 KiB, but may change in the future.
  pub fn new(inner: R) -> BufReader<R> ⓘ { unimplemented!() }

  /// Attempt to look ahead n bytes.
  pub fn peek(&mut self, n: usize) -> Result<&[u8], Error> { unimplemented!() }

  /// Use `std::io::BufReader::read(&mut self, buf: &mut [u8])` to obtain `Result<usize, Error>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::io::BufReader::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::BufReader::read_buf(&mut self, cursor: BorrowedCursor<'_, u8>)` to obtain `Result<(), Error>`.
  pub fn read_buf(&mut self, cursor: BorrowedCursor<'_, u8>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::BufReader::read_line(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_line(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_until(&mut self, byte: u8, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_until(&mut self, byte: u8, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufReader::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize, Error>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufReader::rewind(&mut self)` to obtain `Result<(), Error>`.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Seek to an offset, in bytes, in the underlying reader.
  pub fn seek(&mut self, pos: SeekFrom) -> Result<u64, Error> { unimplemented!() }

  /// Seeks relative to the current position. If the new position lies within the buffer, the buffer will not be flushed, allowing for more efficient seeks. This method does not return the location of the underlying reader, so the caller must track this information themselves if it is required.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::BufReader::skip_until(&mut self, byte: u8)` to obtain `Result<usize, Error>`.
  pub fn skip_until(&mut self, byte: u8) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::BufReader::split(self, byte: u8)` to obtain `Split<Self> ⓘwhere Self: Sized,`.
  pub fn split(self, byte: u8) -> Split<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::BufReader::stream_len(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_len(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Returns the current seek position from the start of the stream.
  pub fn stream_position(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::BufReader::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::BufReader::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::BufReader::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::BufReader::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Creates a new BufReader<R> with the specified buffer capacity.
  pub fn with_capacity(capacity: usize, inner: R) -> BufReader<R> ⓘ { unimplemented!() }

}
