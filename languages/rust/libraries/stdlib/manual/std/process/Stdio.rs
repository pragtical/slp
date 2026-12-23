use std::process::Stdio;

/// Describes what to do with a standard I/O stream for a child process when passed to the stdin, stdout, and stderr methods of Command.
impl Stdio {

  /// Use `std::process::Stdio::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::Stdio::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::Stdio::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Converts a ChildStderr into a Stdio.
  pub fn from(child: ChildStderr) -> Stdio { unimplemented!() }

  /// Use `std::process::Stdio::from_raw_fd(fd: RawFd)` to obtain `Stdio`.
  pub fn from_raw_fd(fd: RawFd) -> Stdio { unimplemented!() }

  /// Use `std::process::Stdio::from_raw_handle(handle: RawHandle)` to obtain `Stdio`.
  pub fn from_raw_handle(handle: RawHandle) -> Stdio { unimplemented!() }

  /// The child inherits from the corresponding parent descriptor.
  pub fn inherit() -> Stdio { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if this requires Command to create a new pipe.
  pub fn makes_pipe(&self) -> bool { unimplemented!() }

  /// This stream will be ignored. This is the equivalent of attaching the stream to /dev/null.
  pub fn null() -> Stdio { unimplemented!() }

  /// A new pipe should be arranged to connect the parent and child processes.
  pub fn piped() -> Stdio { unimplemented!() }

  /// Use `std::process::Stdio::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::Stdio::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::process::Stdio::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
