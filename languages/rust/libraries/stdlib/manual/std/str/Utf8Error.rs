use std::str::Utf8Error;

/// Errors which can occur when attempting to interpret a sequence of u8 as a string.
impl Utf8Error {

  /// Use `std::str::Utf8Error::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::str::Utf8Error::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::str::Utf8Error::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::str::Utf8Error::clone(&self)` to obtain `Utf8Error`.
  pub fn clone(&self) -> Utf8Error { unimplemented!() }

  /// Use `std::str::Utf8Error::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::str::Utf8Error::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::str::Utf8Error::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::str::Utf8Error::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::str::Utf8Error::eq(&self, other: &Utf8Error)` to obtain `bool`.
  pub fn eq(&self, other: &Utf8Error) -> bool { unimplemented!() }

  /// Provides more information about the failure:
  pub fn error_len(&self) -> Option<usize> { unimplemented!() }

  /// Use `std::str::Utf8Error::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::str::Utf8Error::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::str::Utf8Error::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::str::Utf8Error::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::str::Utf8Error::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::str::Utf8Error::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::str::Utf8Error::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::str::Utf8Error::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::str::Utf8Error::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the index in the given string up to which valid UTF-8 was verified.
  pub fn valid_up_to(&self) -> usize { unimplemented!() }

}
