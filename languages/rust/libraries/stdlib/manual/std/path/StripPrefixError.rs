use std::path::StripPrefixError;

/// An error returned from Path::strip_prefix if the prefix was not found.
impl StripPrefixError {

  /// Use `std::path::StripPrefixError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::path::StripPrefixError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::path::StripPrefixError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::path::StripPrefixError::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::path::StripPrefixError::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::path::StripPrefixError::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::path::StripPrefixError::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::path::StripPrefixError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::path::StripPrefixError::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::path::StripPrefixError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::path::StripPrefixError::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::path::StripPrefixError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::path::StripPrefixError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::path::StripPrefixError::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::path::StripPrefixError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::path::StripPrefixError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::path::StripPrefixError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::path::StripPrefixError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
