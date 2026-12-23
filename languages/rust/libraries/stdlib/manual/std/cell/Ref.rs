use std::cell::Ref;

/// Wraps a borrowed reference to a value in a RefCell box. A wrapper type for an immutably borrowed value from a RefCell<T>.
impl Ref {

  /// Use `std::cell::Ref::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::Ref::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Copies a Ref.
  pub fn clone(orig: &Ref<'b, T>) -> Ref<'b, T> { unimplemented!() }

  /// Use `std::cell::Ref::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Makes a new Ref for an optional component of the borrowed data. The original guard is returned as an Err(..) if the closure returns None.
  pub fn filter_map( orig: Ref<'b, T>, f: F, ) -> Result<Ref<'b, U>, Ref<'b, T>>where F: FnOnce(&T) -> Option<&U>, U: ?Sized, { unimplemented!() }

  /// Use `std::cell::Ref::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts into a reference to the underlying data.
  pub fn leak(orig: Ref<'b, T>) -> &'b T { unimplemented!() }

  /// Makes a new Ref for a component of the borrowed data.
  pub fn map(orig: Ref<'b, T>, f: F) -> Ref<'b, U>where F: FnOnce(&T) -> &U, U: ?Sized, { unimplemented!() }

  /// Splits a Ref into multiple Refs for different components of the borrowed data.
  pub fn map_split(orig: Ref<'b, T>, f: F) -> (Ref<'b, U>, Ref<'b, V>)where F: FnOnce(&T) -> (&U, &V), U: ?Sized, V: ?Sized, { unimplemented!() }

  /// Use `std::cell::Ref::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::cell::Ref::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::Ref::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to makes a new Ref for a component of the borrowed data. On failure, the original guard is returned alongside with the error returned by the closure.
  pub fn try_map( orig: Ref<'b, T>, f: impl FnOnce(&T) -> Result<&U, E>, ) -> Result<Ref<'b, U>, (Ref<'b, T>, E)>where U: ?Sized, { unimplemented!() }

  /// Use `std::cell::Ref::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
