use std::sync::poison::PoisonError;

/// A type of error which can be returned whenever a lock is acquired.
impl PoisonError {

  /// Use `std::sync::poison::PoisonError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::from(err: PoisonError<T>)` to obtain `TryLockError<T>`.
  pub fn from(err: PoisonError<T>) -> TryLockError<T> { unimplemented!() }

  /// Reaches into this error indicating that a lock is poisoned, returning a mutable reference to the associated data.
  pub fn get_mut(&mut self) -> &mut T { unimplemented!() }

  /// Reaches into this error indicating that a lock is poisoned, returning a reference to the associated data.
  pub fn get_ref(&self) -> &T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes this error indicating that a lock is poisoned, returning the associated data.
  pub fn into_inner(self) -> T { unimplemented!() }

  /// Creates a PoisonError.
  pub fn new(data: T) -> PoisonError<T> { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::poison::PoisonError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
