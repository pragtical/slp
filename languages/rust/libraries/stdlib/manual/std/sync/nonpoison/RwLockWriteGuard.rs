use std::sync::nonpoison::RwLockWriteGuard;

/// RAII structure used to release the exclusive write access of a lock when dropped.
impl RwLockWriteGuard {

  /// Use `std::sync::nonpoison::RwLockWriteGuard::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::deref(&self)` to obtain `&T`.
  pub fn deref(&self) -> &T { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::deref_mut(&mut self)` to obtain `&mut T`.
  pub fn deref_mut(&mut self) -> &mut T { unimplemented!() }

  /// Downgrades a write-locked RwLockWriteGuard into a read-locked RwLockReadGuard.
  pub fn downgrade(s: Self) -> RwLockReadGuard<'rwlock, T> { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::drop(&mut self)` to obtain `()`.
  pub fn drop(&mut self) -> () { unimplemented!() }

  /// Makes a MappedRwLockWriteGuard for a component of the borrowed data. The original guard is returned as an Err(...) if the closure returns None.
  pub fn filter_map( orig: Self, f: F, ) -> Result<MappedRwLockWriteGuard<'rwlock, U>, Self>where F: FnOnce(&mut T) -> Option<&mut U>, U: ?Sized, { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Makes a MappedRwLockWriteGuard for a component of the borrowed data, e.g. an enum variant.
  pub fn map(orig: Self, f: F) -> MappedRwLockWriteGuard<'rwlock, U>where F: FnOnce(&mut T) -> &mut U, U: ?Sized, { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::pin_drop(self: Pin<&mut Self>)` to obtain `()`.
  pub fn pin_drop(self: Pin<&mut Self>) -> () { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::nonpoison::RwLockWriteGuard::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
