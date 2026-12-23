use std::process::ExitStatusError;

/// Describes the result of a process after it has failed
impl ExitStatusError {

  /// Use `std::process::ExitStatusError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::ExitStatusError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::ExitStatusError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::process::ExitStatusError::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::process::ExitStatusError::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::process::ExitStatusError::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::process::ExitStatusError::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Reports the exit code, if applicable, from an ExitStatusError.
  pub fn code(&self) -> Option<i32> { unimplemented!() }

  /// Reports the exit code, if applicable, from an ExitStatusError, as a NonZero.
  pub fn code_nonzero(&self) -> Option<NonZero<i32>> { unimplemented!() }

  /// Use `std::process::ExitStatusError::continued(&self)` to obtain `bool`.
  pub fn continued(&self) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatusError::core_dumped(&self)` to obtain `bool`.
  pub fn core_dumped(&self) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatusError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::process::ExitStatusError::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatusError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::process::ExitStatusError::from(error: ExitStatusError)` to obtain `Self`.
  pub fn from(error: ExitStatusError) -> Self { unimplemented!() }

  /// Use `std::process::ExitStatusError::from_raw(raw: i32)` to obtain `Self`.
  pub fn from_raw(raw: i32) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::process::ExitStatusError::into_raw(self)` to obtain `i32`.
  pub fn into_raw(self) -> i32 { unimplemented!() }

  /// Converts an ExitStatusError (back) to an ExitStatus.
  pub fn into_status(&self) -> ExitStatus { unimplemented!() }

  /// Use `std::process::ExitStatusError::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::process::ExitStatusError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::process::ExitStatusError::signal(&self)` to obtain `Option<i32>`.
  pub fn signal(&self) -> Option<i32> { unimplemented!() }

  /// Use `std::process::ExitStatusError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::process::ExitStatusError::stopped_signal(&self)` to obtain `Option<i32>`.
  pub fn stopped_signal(&self) -> Option<i32> { unimplemented!() }

  /// Use `std::process::ExitStatusError::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::process::ExitStatusError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::process::ExitStatusError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::ExitStatusError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::process::ExitStatusError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
