use std::sync::poison::TryLockError;

/// An enumeration of possible errors associated with a TryLockResult which can occur while trying to acquire a lock, from the try_lock method on a Mutex or the try_read and try_write methods on an RwLock.
impl TryLockError {

  /// Use `std::sync::poison::TryLockError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::from(err: PoisonError<T>)` to obtain `TryLockError<T>`.
  pub fn from(err: PoisonError<T>) -> TryLockError<T> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::poison::TryLockError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
