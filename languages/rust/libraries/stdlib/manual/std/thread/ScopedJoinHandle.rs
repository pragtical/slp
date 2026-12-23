use std::thread::ScopedJoinHandle;

/// An owned permission to join on a scoped thread (block on its termination).
impl ScopedJoinHandle {

  /// Use `std::thread::ScopedJoinHandle::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::thread::ScopedJoinHandle::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::thread::ScopedJoinHandle::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Checks if the associated thread has finished running its main function.
  pub fn is_finished(&self) -> bool { unimplemented!() }

  /// Waits for the associated thread to finish.
  pub fn join(self) -> Result<T> { unimplemented!() }

  /// Extracts a handle to the underlying thread.
  pub fn thread(&self) -> &Thread { unimplemented!() }

  /// Use `std::thread::ScopedJoinHandle::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::thread::ScopedJoinHandle::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::thread::ScopedJoinHandle::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
