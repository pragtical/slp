use std::cell::BorrowMutError;

/// An error returned by RefCell::try_borrow_mut.
impl BorrowMutError {

  /// Use `std::cell::BorrowMutError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::cell::BorrowMutError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::cell::BorrowMutError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::cell::BorrowMutError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::cell::BorrowMutError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::cell::BorrowMutError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::cell::BorrowMutError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::cell::BorrowMutError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::cell::BorrowMutError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::cell::BorrowMutError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::cell::BorrowMutError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
