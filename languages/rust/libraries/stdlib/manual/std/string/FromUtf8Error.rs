use std::string::FromUtf8Error;

/// A possible error value when converting a String from a UTF-8 byte vector.
impl FromUtf8Error {

  /// Returns a slice of u8s bytes that were attempted to convert to a String.
  pub fn as_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::string::FromUtf8Error::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::string::FromUtf8Error::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::string::FromUtf8Error::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::string::FromUtf8Error::clone(&self)` to obtain `FromUtf8Error`.
  pub fn clone(&self) -> FromUtf8Error { unimplemented!() }

  /// Use `std::string::FromUtf8Error::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::string::FromUtf8Error::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::string::FromUtf8Error::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::string::FromUtf8Error::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::string::FromUtf8Error::eq(&self, other: &FromUtf8Error)` to obtain `bool`.
  pub fn eq(&self, other: &FromUtf8Error) -> bool { unimplemented!() }

  /// Use `std::string::FromUtf8Error::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the bytes that were attempted to convert to a String.
  pub fn into_bytes(self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Converts the bytes into a String lossily, substituting invalid UTF-8 sequences with replacement characters.
  pub fn into_utf8_lossy(self) -> String { unimplemented!() }

  /// Use `std::string::FromUtf8Error::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::string::FromUtf8Error::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::string::FromUtf8Error::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::string::FromUtf8Error::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::string::FromUtf8Error::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::string::FromUtf8Error::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::string::FromUtf8Error::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::string::FromUtf8Error::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Fetch a Utf8Error to get more details about the conversion failure.
  pub fn utf8_error(&self) -> Utf8Error { unimplemented!() }

}
