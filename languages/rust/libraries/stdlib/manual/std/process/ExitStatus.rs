use std::process::ExitStatus;

/// Describes the result of a process after it has terminated.
impl ExitStatus {

  /// Use `std::process::ExitStatus::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::ExitStatus::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::ExitStatus::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::process::ExitStatus::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::process::ExitStatus::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::process::ExitStatus::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns the exit code of the process, if any.
  pub fn code(&self) -> Option<i32> { unimplemented!() }

  /// Use `std::process::ExitStatus::continued(&self)` to obtain `bool`.
  pub fn continued(&self) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatus::core_dumped(&self)` to obtain `bool`.
  pub fn core_dumped(&self) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatus::default()` to obtain `Self`.
  pub fn default() -> Self { unimplemented!() }

  /// Use `std::process::ExitStatus::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Was termination successful? Returns a Result.
  pub fn exit_ok(&self) -> Result<(), ExitStatusError> { unimplemented!() }

  /// Use `std::process::ExitStatus::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::process::ExitStatus::from(error: ExitStatusError)` to obtain `Self`.
  pub fn from(error: ExitStatusError) -> Self { unimplemented!() }

  /// Use `std::process::ExitStatus::from_raw(raw: i32)` to obtain `Self`.
  pub fn from_raw(raw: i32) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::process::ExitStatus::into_raw(self)` to obtain `i32`.
  pub fn into_raw(self) -> i32 { unimplemented!() }

  /// Use `std::process::ExitStatus::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatus::signal(&self)` to obtain `Option<i32>`.
  pub fn signal(&self) -> Option<i32> { unimplemented!() }

  /// Use `std::process::ExitStatus::stopped_signal(&self)` to obtain `Option<i32>`.
  pub fn stopped_signal(&self) -> Option<i32> { unimplemented!() }

  /// Was termination successful? Signal termination is not considered a success, and success is defined as a zero exit status.
  pub fn success(&self) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatus::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::process::ExitStatus::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::process::ExitStatus::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::ExitStatus::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::process::ExitStatus::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
