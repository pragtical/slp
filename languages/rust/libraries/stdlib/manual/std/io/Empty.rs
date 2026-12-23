use std::io::Empty;

/// Empty ignores any data written via Write, and will always be empty (returning zero bytes) when read via Read.
impl Empty {

  /// Use `std::io::Empty::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::Empty::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::Empty::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::clone(&self)` to obtain `Empty ⓘ`.
  pub fn clone(&self) -> Empty ⓘ { unimplemented!() }

  /// Use `std::io::Empty::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::io::Empty::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::io::Empty::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::io::Empty::consume(&mut self, _n: usize)` to obtain `()`.
  pub fn consume(&mut self, _n: usize) -> () { unimplemented!() }

  /// Use `std::io::Empty::default()` to obtain `Empty ⓘ`.
  pub fn default() -> Empty ⓘ { unimplemented!() }

  /// Use `std::io::Empty::fill_buf(&mut self)` to obtain `Result<&[u8], Error>`.
  pub fn fill_buf(&mut self) -> Result<&[u8], Error> { unimplemented!() }

  /// Use `std::io::Empty::flush(&mut self)` to obtain `Result<(), Error>`.
  pub fn flush(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::io::Empty::has_data_left(&mut self)` to obtain `Result<bool, Error>`.
  pub fn has_data_left(&mut self) -> Result<bool, Error> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::io::Empty::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::io::Empty::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::io::Empty::lines(self)` to obtain `Lines<Self> ⓘwhere Self: Sized,`.
  pub fn lines(self) -> Lines<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::read(&mut self, _buf: &mut [u8])` to obtain `Result<usize, Error>`.
  pub fn read(&mut self, _buf: &mut [u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::io::Empty::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::read_buf(&mut self, _cursor: BorrowedCursor<'_, u8>)` to obtain `Result<(), Error>`.
  pub fn read_buf(&mut self, _cursor: BorrowedCursor<'_, u8>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::read_line(&mut self, _buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_line(&mut self, _buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::read_to_end(&mut self, _buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_to_end(&mut self, _buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::read_to_string(&mut self, _buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, _buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::read_until(&mut self, _byte: u8, _buf: &mut Vec<u8>)` to obtain `Result<usize, Error>`.
  pub fn read_until(&mut self, _byte: u8, _buf: &mut Vec<u8>) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::read_vectored( &mut self, _bufs: &mut [IoSliceMut<'_>], )` to obtain `Result<usize, Error>`.
  pub fn read_vectored( &mut self, _bufs: &mut [IoSliceMut<'_>], ) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::rewind(&mut self)` to obtain `Result<(), Error>`.
  pub fn rewind(&mut self) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::seek(&mut self, _pos: SeekFrom)` to obtain `Result<u64, Error>`.
  pub fn seek(&mut self, _pos: SeekFrom) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::Empty::seek_relative(&mut self, offset: i64)` to obtain `Result<(), Error>`.
  pub fn seek_relative(&mut self, offset: i64) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::skip_until(&mut self, _byte: u8)` to obtain `Result<usize, Error>`.
  pub fn skip_until(&mut self, _byte: u8) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::split(self, byte: u8)` to obtain `Split<Self> ⓘwhere Self: Sized,`.
  pub fn split(self, byte: u8) -> Split<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::stream_len(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_len(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::Empty::stream_position(&mut self)` to obtain `Result<u64, Error>`.
  pub fn stream_position(&mut self) -> Result<u64, Error> { unimplemented!() }

  /// Use `std::io::Empty::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::Empty::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::io::Empty::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::Empty::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::Empty::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::io::Empty::write(&mut self, buf: &[u8])` to obtain `Result<usize, Error>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::Empty::write_all(&mut self, _buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, _buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::write_all_vectored(&mut self, _bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, _bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::write_fmt(&mut self, _args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, _args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::Empty::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize, Error>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize, Error> { unimplemented!() }

}
