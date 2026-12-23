use std::collections::TryReserveErrorKind;

/// Details of the allocation that caused a TryReserveError
impl TryReserveErrorKind {

  /// Use `std::collections::TryReserveErrorKind::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::clone(&self)` to obtain `TryReserveErrorKind`.
  pub fn clone(&self) -> TryReserveErrorKind { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::eq(&self, other: &TryReserveErrorKind)` to obtain `bool`.
  pub fn eq(&self, other: &TryReserveErrorKind) -> bool { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Always evaluates to TryReserveErrorKind::CapacityOverflow.
  pub fn from(_: LayoutError) -> TryReserveErrorKind { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::collections::TryReserveErrorKind::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
