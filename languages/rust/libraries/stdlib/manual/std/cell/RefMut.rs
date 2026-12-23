use std::cell::RefMut;

/// A wrapper type for a mutably borrowed value from a RefCell<T>.
impl RefMut {

  /// Use `std::cell::RefMut::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::RefMut::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cell::RefMut::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::cell::RefMut::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Makes a new RefMut for an optional component of the borrowed data. The original guard is returned as an Err(..) if the closure returns None.
  pub fn filter_map( orig: RefMut<'b, T>, f: F, ) -> Result<RefMut<'b, U>, RefMut<'b, T>>where F: FnOnce(&mut T) -> Option<&mut U>, U: ?Sized, { unimplemented!() }

  /// Use `std::cell::RefMut::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Converts into a mutable reference to the underlying data.
  pub fn leak(orig: RefMut<'b, T>) -> &'b mut T { unimplemented!() }

  /// Makes a new RefMut for a component of the borrowed data, e.g., an enum variant.
  pub fn map(orig: RefMut<'b, T>, f: F) -> RefMut<'b, U>where F: FnOnce(&mut T) -> &mut U, U: ?Sized, { unimplemented!() }

  /// Splits a RefMut into multiple RefMuts for different components of the borrowed data.
  pub fn map_split( orig: RefMut<'b, T>, f: F, ) -> (RefMut<'b, U>, RefMut<'b, V>)where F: FnOnce(&mut T) -> (&mut U, &mut V), U: ?Sized, V: ?Sized, { unimplemented!() }

  /// Use `std::cell::RefMut::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::cell::RefMut::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::RefMut::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Tries to makes a new RefMut for a component of the borrowed data. On failure, the original guard is returned alongside with the error returned by the closure.
  pub fn try_map( orig: RefMut<'b, T>, f: impl FnOnce(&mut T) -> Result<&mut U, E>, ) -> Result<RefMut<'b, U>, (RefMut<'b, T>, E)>where U: ?Sized, { unimplemented!() }

  /// Use `std::cell::RefMut::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
