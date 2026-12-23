use std::io::Take;

/// Reader adapter which limits the bytes read from an underlying reader.
impl Take {

  /// Use `std::io::Take::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::Take::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::Take::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Take::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Take::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Use `std::io::Take::consume(&mut self, amt: usize)` to obtain `()`.
  pub fn consume(&mut self, amt: usize) -> () { unimplemented!() }

  /// Use `std::io::Take::fill_buf(&mut self)` to obtain `Result<&[u8], Error>`.
  pub fn fill_buf(&mut self) -> Result<&[u8], Error> { unimplemented!() }

  /// Use `std::io::Take::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Gets a mutable reference to the underlying reader.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Gets a reference to the underlying reader.
  pub fn get_ref(&self) -> &T { unimplemented!() }

  /// Use `std::io::Take::has_data_left(&mut self)` to obtain `Result<bool, Error>`.
  pub fn has_data_left(&mut self) -> Result<bool, Error> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the Take, returning the wrapped reader.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Use `std::io::Take::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Returns the number of bytes that can be read before this instance will return EOF.
  pub fn limit(&self) -> u64 { unimplemented!() }

  /// Use `std::io::Take::lines(self)` to obtain `Lines<Self> ⓘwhere Self: Sized,`.
  pub fn lines(self) -> Lines<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Returns the number of bytes read so far.
  pub fn position(&self) -> u64 { unimplemented!() }

  /// Use `std::io::Take::read(&mut self, buf: &mut [u8])` to obtain `Result<usize, Error>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Take::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::io::Take::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::Take::read_buf(&mut self, buf: BorrowedCursor<'_, u8>)` to obtain `Result<(), Error>`.
  pub fn read_buf(&mut self, buf: BorrowedCursor<'_, u8>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Take::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Take::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Take::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::Take::read_line(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_line(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Take::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Take::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Take::read_until(&mut self, byte: u8, buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_until(&mut self, byte: u8, buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Take::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize, Error>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Take::rewind(&mut self)` to obtain `Result<(), Error>`.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Take::seek(&mut self, pos: SeekFrom)` to obtain `Result<u64, Error>`.
  pub fn seek(&mut self, pos: SeekFrom) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::Take::seek_relative(&mut self, offset: i64)` to obtain `Result<(), Error>`.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Sets the number of bytes that can be read before this instance will return EOF. This is the same as constructing a new Take instance, so the amount of bytes read and the previous limit value don’t matter when calling this method.
  pub fn set_limit(&mut self, limit: u64) -> () { unimplemented!() }

  /// Use `std::io::Take::skip_until(&mut self, byte: u8)` to obtain `Result<usize, Error>`.
  pub fn skip_until(&mut self, byte: u8) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Take::split(self, byte: u8)` to obtain `Split<Self> ⓘwhere Self: Sized,`.
  pub fn split(self, byte: u8) -> Split<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Take::stream_len(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_len(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::Take::stream_position(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_position(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::Take::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Take::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::Take::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::Take::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
