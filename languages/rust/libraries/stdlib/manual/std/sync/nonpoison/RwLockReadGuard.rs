use std::sync::nonpoison::RwLockReadGuard;

/// RAII structure used to release the shared read access of a lock when dropped.
impl RwLockReadGuard {

  /// Use `std::sync::nonpoison::RwLockReadGuard::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Makes a MappedRwLockReadGuard for a component of the borrowed data. The original guard is returned as an Err(...) if the closure returns None.
  pub fn filter_map( orig: Self, f: F, ) -> Result<MappedRwLockReadGuard<'rwlock, U>, Self>where F: FnOnce(&T) -> Option<&U>, U: ?Sized, { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Makes a MappedRwLockReadGuard for a component of the borrowed data, e.g. an enum variant.
  pub fn map(orig: Self, f: F) -> MappedRwLockReadGuard<'rwlock, U>where F: FnOnce(&T) -> &U, U: ?Sized, { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockReadGuard::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
