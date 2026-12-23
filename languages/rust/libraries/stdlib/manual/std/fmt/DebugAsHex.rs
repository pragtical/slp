use std::fmt::DebugAsHex;

/// Specifies whether the Debug trait should use lower-/upper-case hexadecimal or normal integers.
impl DebugAsHex {

  /// Use `std::fmt::DebugAsHex::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::clone(&self)` to obtain `DebugAsHex`.
  pub fn clone(&self) -> DebugAsHex { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::eq(&self, other: &DebugAsHex)` to obtain `bool`.
  pub fn eq(&self, other: &DebugAsHex) -> bool { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fmt::DebugAsHex::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
