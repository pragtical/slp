use std::sync::ReentrantLock;

/// A re-entrant mutual exclusion lock
impl ReentrantLock {

  /// Use `std::sync::ReentrantLock::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::ReentrantLock::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns a raw pointer to the underlying data.
  pub fn data_ptr(&self) -> *const T { unimplemented!() }

  /// Use `std::sync::ReentrantLock::default()` to obtain `Self`.
  pub fn default() -> Self { unimplemented!() }

  /// Use `std::sync::ReentrantLock::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::sync::ReentrantLock::from(t: T)` to obtain `Self`.
  pub fn from(t: T) -> Self { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes this lock, returning the underlying data.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Acquires the lock, blocking the current thread until it is able to do so.
  pub fn lock(&self) -> ReentrantLockGuard<'_, T> { unimplemented!() }

  /// Creates a new re-entrant lock in an unlocked state ready for use.
  pub fn new(t: T) -> ReentrantLock<T> { unimplemented!() }

  /// Use `std::sync::ReentrantLock::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::ReentrantLock::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::ReentrantLock::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
