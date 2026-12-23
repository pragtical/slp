use std::panic::PanicHookInfo;

/// A struct providing information about a panic.
impl PanicHookInfo {

  /// Use `std::panic::PanicHookInfo::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::panic::PanicHookInfo::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns whether the panic handler is allowed to unwind the stack from the point where the panic occurred.
  pub fn can_unwind(&self) -> bool { unimplemented!() }

  /// Use `std::panic::PanicHookInfo::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns information about the location from which the panic originated, if available.
  pub fn location(&self) -> Option<&'static Location<'static>> { unimplemented!() }

  /// Returns the payload associated with the panic.
  pub fn payload(&self) -> &(dyn Any + Send) { unimplemented!() }

  /// Returns the payload associated with the panic, if it is a string.
  pub fn payload_as_str(&self) -> Option<&str> { unimplemented!() }

  /// Use `std::panic::PanicHookInfo::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::panic::PanicHookInfo::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::panic::PanicHookInfo::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::panic::PanicHookInfo::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
