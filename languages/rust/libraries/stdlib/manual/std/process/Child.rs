use std::process::Child;

/// Representation of a running or exited child process.
impl Child {

  /// Use `std::process::Child::as_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn as_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::process::Child::as_raw_handle(&self)` to obtain `RawHandle`.
  pub fn as_raw_handle(&self) -> RawHandle { unimplemented!() }

  /// Use `std::process::Child::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::Child::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::Child::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Takes ownership of a Child’s process handle.
  pub fn from(child: Child) -> OwnedHandle { unimplemented!() }

  /// Returns the OS-assigned process identifier associated with this child.
  pub fn id(&self) -> u32 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::process::Child::into_pidfd(self)` to obtain `Result<PidFd, Self>`.
  pub fn into_pidfd(self) -> Result<PidFd, Self> { unimplemented!() }

  /// Use `std::process::Child::into_raw_handle(self)` to obtain `RawHandle`.
  pub fn into_raw_handle(self) -> RawHandle { unimplemented!() }

  /// Forces the child process to exit. If the child has already exited, Ok(()) is returned.
  pub fn kill(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::process::Child::kill_process_group(&mut self)` to obtain `Result<()>`.
  pub fn kill_process_group(&mut self) -> Result<()> { unimplemented!() }

  /// Use `std::process::Child::main_thread_handle(&self)` to obtain `BorrowedHandle<'_>`.
  pub fn main_thread_handle(&self) -> BorrowedHandle<'_> { unimplemented!() }

  /// Use `std::process::Child::pidfd(&self)` to obtain `Result<&PidFd>`.
  pub fn pidfd(&self) -> Result<&PidFd> { unimplemented!() }

  /// Use `std::process::Child::send_process_group_signal(&self, signal: i32)` to obtain `Result<()>`.
  pub fn send_process_group_signal(&self, signal: i32) -> Result<()> { unimplemented!() }

  /// Use `std::process::Child::send_signal(&self, signal: i32)` to obtain `Result<()>`.
  pub fn send_signal(&self, signal: i32) -> Result<()> { unimplemented!() }

  /// Use `std::process::Child::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::Child::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to collect the exit status of the child if it has already exited.
  pub fn try_wait(&mut self) -> Result<Option<ExitStatus>> { unimplemented!() }

  /// Use `std::process::Child::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Waits for the child to exit completely, returning the status that it exited with. This function will continue to have the same return value after it has been called at least once.
  pub fn wait(&mut self) -> Result<ExitStatus> { unimplemented!() }

  /// Simultaneously waits for the child to exit and collect all remaining output on the stdout/stderr handles, returning an Output instance.
  pub fn wait_with_output(self) -> Result<Output> { unimplemented!() }

}
