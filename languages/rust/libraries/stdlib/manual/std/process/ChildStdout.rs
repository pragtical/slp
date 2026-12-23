use std::process::ChildStdout;

/// A handle to a child process’s standard output (stdout).
impl ChildStdout {

  /// Use `std::process::ChildStdout::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::process::ChildStdout::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::process::ChildStdout::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::process::ChildStdout::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::process::ChildStdout::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::ChildStdout::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::ChildStdout::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::process::ChildStdout::bytes(self)` to obtain `Bytes<Self> ⓘwhere Self: Sized,`.
  pub fn bytes(self) -> Bytes<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::process::ChildStdout::chain(self, next: R)` to obtain `Chain<Self, R> ⓘwhere R: Read, Self: Sized,`.
  pub fn chain(self, next: R) -> Chain<Self, R> ⓘwhere R: Read, Self: Sized, { unimplemented!() }

  /// Use `std::process::ChildStdout::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Takes ownership of a ChildStdout’s file descriptor.
  pub fn from(child_stdout: ChildStdout) -> OwnedFd { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::process::ChildStdout::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::process::ChildStdout::into_raw_handle(self)` to obtain `RawHandle`.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

  /// Use `std::process::ChildStdout::is_read_vectored(&self)` to obtain `bool`.
  pub fn is_read_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::process::ChildStdout::read(&mut self, buf: &mut [u8])` to obtain `Result<usize>`.
  pub fn read(&mut self, buf: &mut [u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::process::ChildStdout::read_array(&mut self)` to obtain `Result<[u8`.
  pub fn read_array(&mut self) -> Result<[u8 { unimplemented!() }

  /// Use `std::process::ChildStdout::read_be(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_be(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::process::ChildStdout::read_buf(&mut self, buf: BorrowedCursor<'_, u8>)` to obtain `Result<()>`.
  pub fn read_buf(&mut self, buf: BorrowedCursor<'_, u8>) -> Result<()> { unimplemented!() }

  /// Use `std::process::ChildStdout::read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, )` to obtain `Result<(), Error>`.
  pub fn read_buf_exact( &mut self, cursor: BorrowedCursor<'_, u8>, ) -> Result<(), Error> { unimplemented!() }

  /// Use `std::process::ChildStdout::read_exact(&mut self, buf: &mut [u8])` to obtain `Result<(), Error>`.
  pub fn read_exact(&mut self, buf: &mut [u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::process::ChildStdout::read_le(&mut self)` to obtain `Result<T, Error>where T: FromEndianBytes, Self: Sized,`.
  pub fn read_le(&mut self) -> Result<T, Error>where T: FromEndianBytes, Self: Sized, { unimplemented!() }

  /// Use `std::process::ChildStdout::read_to_end(&mut self, buf: &mut Vec<u8>)` to obtain `Result<usize>`.
  pub fn read_to_end(&mut self, buf: &mut Vec<u8>) -> Result<usize> { unimplemented!() }

  /// Use `std::process::ChildStdout::read_to_string(&mut self, buf: &mut String)` to obtain `Result<usize, Error>`.
  pub fn read_to_string(&mut self, buf: &mut String) -> Result<usize, Error> { unimplemented!() }

  /// Use `std::process::ChildStdout::read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>])` to obtain `Result<usize>`.
  pub fn read_vectored(&mut self, bufs: &mut [IoSliceMut<'_>]) -> Result<usize> { unimplemented!() }

  /// Use `std::process::ChildStdout::take(self, limit: u64)` to obtain `Take<Self> ⓘwhere Self: Sized,`.
  pub fn take(self, limit: u64) -> Take<Self> ⓘwhere Self: Sized, { unimplemented!() }

  /// Use `std::process::ChildStdout::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::ChildStdout::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::process::ChildStdout::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
