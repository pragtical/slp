use std::os::linux::process::PidFd;

/// This type represents a file descriptor that refers to a process.
impl PidFd {

  /// Use `std::os::linux::process::PidFd::as_fd(&self)` to obtain `BorrowedFd<'_>`.
  pub fn as_fd(&self) -> BorrowedFd<'_> { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::as_raw_fd(&self)` to obtain `RawFd`.
  pub fn as_raw_fd(&self) -> RawFd { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::from(fd: OwnedFd)` to obtain `Self`.
  pub fn from(fd: OwnedFd) -> Self { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::from_raw_fd(fd: RawFd)` to obtain `Self`.
  pub fn from_raw_fd(fd: RawFd) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::into_raw_fd(self)` to obtain `RawFd`.
  pub fn into_raw_fd(self) -> RawFd { unimplemented!() }

  /// Forces the child process to exit.
  pub fn kill(&self) -> Result<()> { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to collect the exit status of the child if it has already exited.
  pub fn try_wait(&self) -> Result<Option<ExitStatus>> { unimplemented!() }

  /// Use `std::os::linux::process::PidFd::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Waits for the child to exit completely, returning the status that it exited with.
  pub fn wait(&self) -> Result<ExitStatus> { unimplemented!() }

}
