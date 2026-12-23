use std::ops::Bound;

/// An endpoint of a range of keys.
impl Bound {

  /// Converts from &mut Bound<T> to Bound<&mut T>.
  pub fn as_mut(&mut self) -> Bound<&mut T> { unimplemented!() }

  /// Converts from &Bound<T> to Bound<&T>.
  pub fn as_ref(&self) -> Bound<&T> { unimplemented!() }

  /// Use `std::ops::Bound::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ops::Bound::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ops::Bound::clone(&self)` to obtain `Bound<T>`.
  pub fn clone(&self) -> Bound<T> { unimplemented!() }

  /// Use `std::ops::Bound::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ops::Bound::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ops::Bound::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Map a Bound<&T> to a Bound<T> by cloning the contents of the bound.
  pub fn cloned(self) -> Bound<T>where T: Clone, { unimplemented!() }

  /// Map a Bound<&T> to a Bound<T> by copying the contents of the bound.
  pub fn copied(self) -> Bound<T> { unimplemented!() }

  /// Use `std::ops::Bound::eq(&self, other: &Bound<T>)` to obtain `bool`.
  pub fn eq(&self, other: &Bound<T>) -> bool { unimplemented!() }

  /// Use `std::ops::Bound::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::ops::Bound::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::ops::Bound::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Maps a Bound<T> to a Bound<U> by applying a function to the contained value (including both Included and Excluded), returning a Bound of the same kind.
  pub fn map(self, f: F) -> Bound<U>where F: FnOnce(T) -> U, { unimplemented!() }

  /// Use `std::ops::Bound::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ops::Bound::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::ops::Bound::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ops::Bound::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ops::Bound::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
