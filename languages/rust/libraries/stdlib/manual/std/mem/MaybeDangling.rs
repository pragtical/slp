use std::mem::MaybeDangling;

/// Allows wrapped references and boxes to dangle.
impl MaybeDangling {

  /// Returns a mutable reference to the inner value.
  pub fn as_mut(&mut self) -> &mut P { unimplemented!() }

  /// Returns a reference to the inner value.
  pub fn as_ref(&self) -> &P { unimplemented!() }

  /// Use `std::mem::MaybeDangling::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::mem::MaybeDangling::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::mem::MaybeDangling::clone(&self)` to obtain `MaybeDangling<P>`.
  pub fn clone(&self) -> MaybeDangling<P> { unimplemented!() }

  /// Use `std::mem::MaybeDangling::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::mem::MaybeDangling::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::mem::MaybeDangling::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::mem::MaybeDangling::default()` to obtain `MaybeDangling<P>`.
  pub fn default() -> MaybeDangling<P> { unimplemented!() }

  /// Use `std::mem::MaybeDangling::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Extracts the value from the MaybeDangling container.
  pub fn into_inner(self) -> Pwhere P: Sized, { unimplemented!() }

  /// Wraps a value in a MaybeDangling, allowing it to dangle.
  pub fn new(x: P) -> MaybeDangling<P>where P: Sized, { unimplemented!() }

  /// Use `std::mem::MaybeDangling::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::mem::MaybeDangling::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::mem::MaybeDangling::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::mem::MaybeDangling::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
