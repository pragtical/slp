use std::io::StdinLock;

/// A locked reference to the Stdin handle.
impl StdinLock {

  /// Use `std::io::StdinLock::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::io::StdinLock::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::io::StdinLock::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::io::StdinLock::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::io::StdinLock::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::StdinLock::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::StdinLock::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::consume(&mut self, n: usize)` to obtain `()`.
  pub fn consume(&mut self, n: usize) -> () { unimplemented!() }

  /// Use `std::io::StdinLock::fill_buf(&mut self)` to obtain `Result<&[u8]>`.
  pub fn fill_buf(&mut self) -> Result<&[u8]> { unimplemented!() }

  /// Use `std::io::StdinLock::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::io::StdinLock::has_data_left(&mut self)` to obtain `Result<bool, Error>`.
  pub fn has_data_left(&mut self) -> Result<bool, Error> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::io::StdinLock::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::io::StdinLock::is_terminal(&self)` to obtain `bool`.
  pub fn is_terminal(&self) -> bool { unimplemented!() }

  /// Use `std::io::StdinLock::lines(self)` to obtain `Lines<Self> ⓘwhere Self: Sized,`.
  pub fn lines(self) -> Lines<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::read(&mut self, buf: &mut [u8])` to obtain `Result<usize>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::io::StdinLock::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::io::StdinLock::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::read_buf(&mut self, buf: BorrowedCursor<'_, u8>)` to obtain `Result<()>`.
  pub fn read_buf(&mut self, buf: BorrowedCursor<'_, u8>) -> Result<()> { unimplemented!() }

  /// Use `std::io::StdinLock::read_buf_exact(&mut self, cursor: BorrowedCursor<'_, u8>)` to obtain `Result<()>`.
  pub fn read_buf_exact(&mut self, cursor: BorrowedCursor<'_, u8>) -> Result<()> { unimplemented!() }

  /// Use `std::io::StdinLock::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<()>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<()> { unimplemented!() }

  /// Use `std::io::StdinLock::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::read_line(&mut self, buf: &mut String)` to obtain `Result<usize>`.
  pub fn read_line(&mut self, buf: &mut String) -> Result<usize> { unimplemented!() }

  /// Use `std::io::StdinLock::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize> { unimplemented!() }

  /// Use `std::io::StdinLock::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize> { unimplemented!() }

  /// Use `std::io::StdinLock::read_until(&mut self, byte: u8, buf: &mut Vec<u8>)` to obtain `Result<usize>`.
  pub fn read_until(&mut self, byte: u8, buf: &mut Vec<u8>) -> Result<usize> { unimplemented!() }

  /// Use `std::io::StdinLock::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize> { unimplemented!() }

  /// Use `std::io::StdinLock::replace_fd(&mut self, replace_with: T)` to obtain `Result<OwnedFd>`.
  pub fn replace_fd(&mut self, replace_with: T) -> Result<OwnedFd> { unimplemented!() }

  /// Use `std::io::StdinLock::replace_handle( &mut self, replace_with: T, )` to obtain `Result<Option<BorrowedHandle<'static>>>`.
  pub fn replace_handle( &mut self, replace_with: T, ) -> Result<Option<BorrowedHandle<'static>>> { unimplemented!() }

  /// Use `std::io::StdinLock::set_fd(&mut self, fd: T)` to obtain `Result<()>`.
  pub fn set_fd(&mut self, fd: T) -> Result<()> { unimplemented!() }

  /// Use `std::io::StdinLock::set_handle(&mut self, handle: Option<T>)` to obtain `Result<()>`.
  pub fn set_handle(&mut self, handle: Option<T>) -> Result<()> { unimplemented!() }

  /// Use `std::io::StdinLock::skip_until(&mut self, byte: u8)` to obtain `Result<usize, Error>`.
  pub fn skip_until(&mut self, byte: u8) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::io::StdinLock::split(self, byte: u8)` to obtain `Split<Self> ⓘwhere Self: Sized,`.
  pub fn split(self, byte: u8) -> Split<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::StdinLock::take_fd(&mut self)` to obtain `Result<OwnedFd>`.
  pub fn take_fd(&mut self) -> Result<OwnedFd> { unimplemented!() }

  /// Use `std::io::StdinLock::take_handle(&mut self)` to obtain `Result<Option<BorrowedHandle<'static>>>`.
  pub fn take_handle(&mut self) -> Result<Option<BorrowedHandle<'static>>> { unimplemented!() }

  /// Use `std::io::StdinLock::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::StdinLock::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::StdinLock::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
