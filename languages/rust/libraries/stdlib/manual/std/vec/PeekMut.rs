use std::vec::PeekMut;

/// Structure wrapping a mutable reference to the last item in a Vec.
impl PeekMut {

  /// Use `std::vec::PeekMut::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::vec::PeekMut::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::vec::PeekMut::deref(&self)` to obtain `&<PeekMut<'a, T, A> as Deref>::Target`.
  pub fn deref(&self) -> &<PeekMut<'a, T, A> as Deref>::Target { unimplemented!() }

  /// Use `std::vec::PeekMut::deref_mut(&mut self)` to obtain `&mut <PeekMut<'a, T, A> as Deref>::Target`.
  pub fn deref_mut(&mut self) -> &mut <PeekMut<'a, T, A> as Deref>::Target { unimplemented!() }

  /// Use `std::vec::PeekMut::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Removes the peeked value from the vector and returns it.
  pub fn pop(this: PeekMut<'a, T, A>) -> T { unimplemented!() }

  /// Use `std::vec::PeekMut::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::vec::PeekMut::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::vec::PeekMut::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
