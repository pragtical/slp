use std::thread::LocalKey;

/// A thread local storage (TLS) key which owns its contents.
impl LocalKey {

  /// Use `std::thread::LocalKey::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::thread::LocalKey::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::thread::LocalKey::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Returns a copy of the contained value.
  pub fn get(&'static self) -> Twhere T: Copy, { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Replaces the contained value, returning the old value.
  pub fn replace(&'static self, value: T) -> T { unimplemented!() }

  /// Sets or initializes the contained value.
  pub fn set(&'static self, value: T) -> () { unimplemented!() }

  /// Takes the contained value, leaving Default::default() in its place.
  pub fn take(&'static self) -> Twhere T: Default, { unimplemented!() }

  /// Use `std::thread::LocalKey::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::thread::LocalKey::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Acquires a reference to the value in this TLS key.
  pub fn try_with(&'static self, f: F) -> Result<R, AccessError>where F: FnOnce(&T) -> R, { unimplemented!() }

  /// Use `std::thread::LocalKey::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Updates the contained value using a function.
  pub fn update(&'static self, f: impl FnOnce(T) -> T) -> () { unimplemented!() }

  /// Acquires a reference to the value in this TLS key.
  pub fn with(&'static self, f: F) -> Rwhere F: FnOnce(&T) -> R, { unimplemented!() }

  /// Acquires a reference to the contained value.
  pub fn with_borrow(&'static self, f: F) -> Rwhere F: FnOnce(&T) -> R, { unimplemented!() }

  /// Acquires a mutable reference to the contained value.
  pub fn with_borrow_mut(&'static self, f: F) -> Rwhere F: FnOnce(&mut T) -> R, { unimplemented!() }

}
