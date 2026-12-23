use std::panic::BacktraceStyle;

/// The configuration for whether and how the default panic hook will capture and display the backtrace.
impl BacktraceStyle {

  /// Use `std::panic::BacktraceStyle::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::panic::BacktraceStyle::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
