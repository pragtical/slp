use std::sync::poison::RwLock;

/// A reader-writer lock
impl RwLock {

  /// Use `std::sync::poison::RwLock::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::poison::RwLock::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Clear the poisoned state from a lock.
  pub fn clear_poison(&self) -> () { unimplemented!() }

  /// Returns a raw pointer to the underlying data.
  pub fn data_ptr(&self) -> *mut T { unimplemented!() }

  /// Creates a new RwLock<T>, with the Default value for T.
  pub fn default() -> RwLock<T> { unimplemented!() }

  /// Use `std::sync::poison::RwLock::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Creates a new instance of an RwLock<T> which is unlocked. This is equivalent to RwLock::new.
  pub fn from(t: T) -> Self { unimplemented!() }

  /// Returns the contained value by cloning it.
  pub fn get_cloned(&self) -> Result<T, PoisonError<()>>where T: Clone, { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> LockResult<&mut T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes this RwLock, returning the underlying data.
  pub fn into_inner(self) -> LockResult<T>where T: Sized, { unimplemented!() }

  /// Determines whether the lock is poisoned.
  pub fn is_poisoned(&self) -> bool { unimplemented!() }

  /// Creates a new instance of an RwLock<T> which is unlocked.
  pub fn new(t: T) -> RwLock<T> { unimplemented!() }

  /// Locks this RwLock with shared read access, blocking the current thread until it can be acquired.
  pub fn read(&self) -> LockResult<RwLockReadGuard<'_, T>> { unimplemented!() }

  /// Replaces the contained value with value, and returns the old contained value.
  pub fn replace(&self, value: T) -> LockResult<T> { unimplemented!() }

  /// Sets the contained value.
  pub fn set(&self, value: T) -> Result<(), PoisonError<T>> { unimplemented!() }

  /// Use `std::sync::poison::RwLock::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::poison::RwLock::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to acquire this RwLock with shared read access.
  pub fn try_read(&self) -> TryLockResult<RwLockReadGuard<'_, T>> { unimplemented!() }

  /// Attempts to lock this RwLock with exclusive write access.
  pub fn try_write(&self) -> TryLockResult<RwLockWriteGuard<'_, T>> { unimplemented!() }

  /// Use `std::sync::poison::RwLock::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Locks this RwLock with exclusive write access, blocking the current thread until it can be acquired.
  pub fn write(&self) -> LockResult<RwLockWriteGuard<'_, T>> { unimplemented!() }

}
