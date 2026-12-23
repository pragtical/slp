use std::sync::poison::Condvar;

/// A Condition Variable
impl Condvar {

  /// Use `std::sync::poison::Condvar::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::poison::Condvar::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates a Condvar which is ready to be waited on and notified.
  pub fn default() -> Condvar { unimplemented!() }

  /// Use `std::sync::poison::Condvar::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new condition variable which is ready to be waited on and notified.
  pub fn new() -> Condvar { unimplemented!() }

  /// Wakes up all blocked threads on this condvar.
  pub fn notify_all(&self) -> () { unimplemented!() }

  /// Wakes up one blocked thread on this condvar.
  pub fn notify_one(&self) -> () { unimplemented!() }

  /// Use `std::sync::poison::Condvar::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::poison::Condvar::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::poison::Condvar::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Blocks the current thread until this condition variable receives a notification.
  pub fn wait( &self, guard: MutexGuard<'a, T>, ) -> LockResult<MutexGuard<'a, T>> { unimplemented!() }

  /// Waits on this condition variable for a notification, timing out after a specified duration.
  pub fn wait_timeout( &self, guard: MutexGuard<'a, T>, dur: Duration, ) -> LockResult<(MutexGuard<'a, T>, WaitTimeoutResult)> { unimplemented!() }

  /// Waits on this condition variable for a notification, timing out after a specified duration.
  pub fn wait_timeout_ms( &self, guard: MutexGuard<'a, T>, ms: u32, ) -> LockResult<(MutexGuard<'a, T>, bool)> { unimplemented!() }

  /// Waits on this condition variable for a notification, timing out after a specified duration.
  pub fn wait_timeout_while( &self, guard: MutexGuard<'a, T>, dur: Duration, condition: F, ) -> LockResult<(MutexGuard<'a, T>, WaitTimeoutResult)>where F: FnMut(&mut T) -> bool, { unimplemented!() }

  /// Blocks the current thread until the provided condition becomes false.
  pub fn wait_while( &self, guard: MutexGuard<'a, T>, condition: F, ) -> LockResult<MutexGuard<'a, T>>where F: FnMut(&mut T) -> bool, { unimplemented!() }

}
