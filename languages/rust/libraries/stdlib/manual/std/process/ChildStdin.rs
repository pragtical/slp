use std::process::ChildStdin;

/// A handle to a child process’s standard input (stdin).
impl ChildStdin {

  /// Use `std::process::ChildStdin::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::process::ChildStdin::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::process::ChildStdin::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::process::ChildStdin::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::process::ChildStdin::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::ChildStdin::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::ChildStdin::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::process::ChildStdin::flush(&mut self)` to obtain `Result<()>`.
  pub fn flush(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::process::ChildStdin::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Takes ownership of a ChildStdin’s file descriptor.
  pub fn from(child_stdin: ChildStdin) -> OwnedFd { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::process::ChildStdin::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Use `std::process::ChildStdin::into_raw_handle(self)` to obtain `RawHandle`.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

  /// Use `std::process::ChildStdin::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::process::ChildStdin::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::ChildStdin::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::process::ChildStdin::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::process::ChildStdin::write(&mut self, buf: &[u8])` to obtain `Result<usize>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::process::ChildStdin::write_all(&mut self, buf: &[u8])` to obtain `Result<(), Error>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::process::ChildStdin::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<(), Error>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<(), Error> { unimplemented!() }

  /// Use `std::process::ChildStdin::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::process::ChildStdin::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize> { unimplemented!() }

}
