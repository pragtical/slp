use std::process::ExitCode;

/// This type represents the status code the current process can return to its parent under normal termination.
impl ExitCode {

  /// Use `std::process::ExitCode::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::ExitCode::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::ExitCode::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::process::ExitCode::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::process::ExitCode::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::process::ExitCode::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::process::ExitCode::default()` to obtain `Self`.
  pub fn default() -> Self { unimplemented!() }

  /// Use `std::process::ExitCode::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Exit the current process with the given ExitCode.
  pub fn exit_process(self) -> ! { unimplemented!() }

  /// Use `std::process::ExitCode::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Constructs an ExitCode from an arbitrary u8 value.
  pub fn from(code: u8) -> Self { unimplemented!() }

  /// Use `std::process::ExitCode::from_raw(raw: u32)` to obtain `Self`.
  pub fn from_raw(raw: u32) -> Self { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::process::ExitCode::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::process::ExitCode::report(self)` to obtain `ExitCode`.
  pub fn report(self) -> ExitCode { unimplemented!() }

  /// Use `std::process::ExitCode::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::process::ExitCode::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::ExitCode::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::process::ExitCode::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
