use std::mem::Assume;

/// Configurable proof assumptions of TransmuteFrom.
impl Assume {

  /// Use `std::mem::Assume::add(self, other_assumptions: Assume)` to obtain `Assume`.
  pub fn add(self, other_assumptions: Assume) -> Assume { unimplemented!() }

  /// Combine the assumptions of self and other_assumptions.
  pub fn and(self, other_assumptions: Assume) -> Assume { unimplemented!() }

  /// Use `std::mem::Assume::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::Assume::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Remove other_assumptions the obligations of self; e.g.:
  pub fn but_not(self, other_assumptions: Assume) -> Assume { unimplemented!() }

  /// Use `std::mem::Assume::clone(&self)` to obtain `Assume`.
  pub fn clone(&self) -> Assume { unimplemented!() }

  /// Use `std::mem::Assume::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::mem::Assume::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::mem::Assume::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::mem::Assume::eq(&self, other: &Assume)` to obtain `bool`.
  pub fn eq(&self, other: &Assume) -> bool { unimplemented!() }

  /// Use `std::mem::Assume::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::mem::Assume::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::mem::Assume::sub(self, other_assumptions: Assume)` to obtain `Assume`.
  pub fn sub(self, other_assumptions: Assume) -> Assume { unimplemented!() }

  /// Use `std::mem::Assume::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::mem::Assume::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::mem::Assume::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::mem::Assume::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
