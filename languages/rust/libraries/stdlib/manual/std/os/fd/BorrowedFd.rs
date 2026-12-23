use std::os::fd::BorrowedFd;

/// A borrowed file descriptor.
impl BorrowedFd {

  /// Use `std::os::fd::BorrowedFd::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a BorrowedFd holding the given raw file descriptor.
  pub fn borrow_raw(fd: RawFd) -> Self { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::is_terminal(&self)` to obtain `bool`.
  pub fn is_terminal(&self) -> bool { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Creates a new OwnedFd instance that shares the same underlying file description as the existing BorrowedFd instance.
  pub fn try_clone_to_owned(&self) -> Result<OwnedFd> { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::os::fd::BorrowedFd::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
