use std::io::StderrLock;

/// A locked reference to the Stderr handle.
impl StderrLock {

  /// Use `std::io::StderrLock::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::io::StderrLock::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::io::StderrLock::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::io::StderrLock::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::io::StderrLock::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::StderrLock::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::StderrLock::by_ref(&mut self)` to obtain `&mut Selfwhere Self: Sized,`.
  pub fn by_ref(&mut self) -> &mut Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::io::StderrLock::flush(&mut self)` to obtain `Result<()>`.
  pub fn flush(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::io::StderrLock::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::io::StderrLock::is_terminal(&self)` to obtain `bool`.
  pub fn is_terminal(&self) -> bool { unimplemented!() }

  /// Use `std::io::StderrLock::is_write_vectored(&self)` to obtain `bool`.
  pub fn is_write_vectored(&self) -> bool { unimplemented!() }

  /// Use `std::io::StderrLock::replace_fd(&mut self, replace_with: T)` to obtain `Result<OwnedFd>`.
  pub fn replace_fd(&mut self, replace_with: T) -> Result<OwnedFd> { unimplemented!() }

  /// Use `std::io::StderrLock::replace_handle( &mut self, replace_with: T, )` to obtain `Result<Option<BorrowedHandle<'static>>>`.
  pub fn replace_handle( &mut self, replace_with: T, ) -> Result<Option<BorrowedHandle<'static>>> { unimplemented!() }

  /// Use `std::io::StderrLock::set_fd(&mut self, fd: T)` to obtain `Result<()>`.
  pub fn set_fd(&mut self, fd: T) -> Result<()> { unimplemented!() }

  /// Use `std::io::StderrLock::set_handle(&mut self, handle: Option<T>)` to obtain `Result<()>`.
  pub fn set_handle(&mut self, handle: Option<T>) -> Result<()> { unimplemented!() }

  /// Use `std::io::StderrLock::take_fd(&mut self)` to obtain `Result<OwnedFd>`.
  pub fn take_fd(&mut self) -> Result<OwnedFd> { unimplemented!() }

  /// Use `std::io::StderrLock::take_handle(&mut self)` to obtain `Result<Option<BorrowedHandle<'static>>>`.
  pub fn take_handle(&mut self) -> Result<Option<BorrowedHandle<'static>>> { unimplemented!() }

  /// Use `std::io::StderrLock::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::StderrLock::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::StderrLock::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::io::StderrLock::write(&mut self, buf: &[u8])` to obtain `Result<usize>`.
  pub fn write(&mut self, buf: &[u8]) -> Result<usize> { unimplemented!() }

  /// Use `std::io::StderrLock::write_all(&mut self, buf: &[u8])` to obtain `Result<()>`.
  pub fn write_all(&mut self, buf: &[u8]) -> Result<()> { unimplemented!() }

  /// Use `std::io::StderrLock::write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>])` to obtain `Result<()>`.
  pub fn write_all_vectored(&mut self, bufs: &mut [IoSlice<'_>]) -> Result<()> { unimplemented!() }

  /// Use `std::io::StderrLock::write_fmt(&mut self, args: Arguments<'_>)` to obtain `Result<(), Error>`.
  pub fn write_fmt(&mut self, args: Arguments<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::io::StderrLock::write_vectored(&mut self, bufs: &[IoSlice<'_>])` to obtain `Result<usize>`.
  pub fn write_vectored(&mut self, bufs: &[IoSlice<'_>]) -> Result<usize> { unimplemented!() }

}
