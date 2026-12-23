use std::sync::poison::Mutex;

/// A mutual exclusion primitive useful for protecting shared data
impl Mutex {

  /// Use `std::sync::poison::Mutex::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::poison::Mutex::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Clear the poisoned state from a mutex.
  pub fn clear_poison(&self) -> () { unimplemented!() }

  /// Returns a raw pointer to the underlying data.
  pub fn data_ptr(&self) -> *mut T { unimplemented!() }

  /// Creates a Mutex<T>, with the Default value for T.
  pub fn default() -> Mutex<T> { unimplemented!() }

  /// Use `std::sync::poison::Mutex::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Creates a new mutex in an unlocked state ready for use. This is equivalent to Mutex::new.
  pub fn from(t: T) -> Self { unimplemented!() }

  /// Returns the contained value by cloning it.
  pub fn get_cloned(&self) -> Result<T, PoisonError<()>>where T: Clone, { unimplemented!() }

  /// Returns a mutable reference to the underlying data.
  pub fn get_mut(&mut self) -> LockResult<&mut T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes this mutex, returning the underlying data.
  pub fn into_inner(self) -> LockResult<T>where T: Sized, { unimplemented!() }

  /// Determines whether the mutex is poisoned.
  pub fn is_poisoned(&self) -> bool { unimplemented!() }

  /// Acquires a mutex, blocking the current thread until it is able to do so.
  pub fn lock(&self) -> LockResult<MutexGuard<'_, T>> { unimplemented!() }

  /// Creates a new mutex in an unlocked state ready for use.
  pub fn new(t: T) -> Mutex<T> { unimplemented!() }

  /// Replaces the contained value with value, and returns the old contained value.
  pub fn replace(&self, value: T) -> LockResult<T> { unimplemented!() }

  /// Sets the contained value.
  pub fn set(&self, value: T) -> Result<(), PoisonError<T>> { unimplemented!() }

  /// Use `std::sync::poison::Mutex::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::poison::Mutex::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Attempts to acquire this lock.
  pub fn try_lock(&self) -> TryLockResult<MutexGuard<'_, T>> { unimplemented!() }

  /// Use `std::sync::poison::Mutex::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
