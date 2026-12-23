use std::io::Error;

/// The error type for I/O operations of the Read, Write, Seek, and associated traits.
impl Error {

  /// Use `std::io::Error::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::io::Error::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::io::Error::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::io::Error::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Attempts to downcast the custom boxed error to E.
  pub fn downcast(self) -> Result<E, Error>where E: Error + Send + Sync + 'static, { unimplemented!() }

  /// Use `std::io::Error::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts an ErrorKind into an Error.
  pub fn from(kind: ErrorKind) -> Error { unimplemented!() }

  /// Creates a new instance of an Error from a particular OS error code.
  pub fn from_raw_os_error(code: RawOsError) -> Error { unimplemented!() }

  /// Returns a mutable reference to the inner error wrapped by this error (if any).
  pub fn get_mut(&mut self) -> Option<&mut (dyn Error + Send + Sync + 'static)> { unimplemented!() }

  /// Returns a reference to the inner error wrapped by this error (if any).
  pub fn get_ref(&self) -> Option<&(dyn Error + Send + Sync + 'static)> { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes the Error, returning its inner error (if any).
  pub fn into_inner(self) -> Option<Box<dyn Error + Send + Sync>> { unimplemented!() }

  /// Returns the corresponding ErrorKind for this error.
  pub fn kind(&self) -> ErrorKind { unimplemented!() }

  /// Returns an error representing the last OS error which occurred.
  pub fn last_os_error() -> Error { unimplemented!() }

  /// Creates a new I/O error from a known kind of error as well as an arbitrary error payload.
  pub fn new(kind: ErrorKind, error: E) -> Errorwhere E: Into<Box<dyn Error + Send + Sync>>, { unimplemented!() }

  /// Creates a new I/O error from an arbitrary error payload.
  pub fn other(error: E) -> Errorwhere E: Into<Box<dyn Error + Send + Sync>>, { unimplemented!() }

  /// Use `std::io::Error::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Returns the OS error that this error represents (if any).
  pub fn raw_os_error(&self) -> Option<i32> { unimplemented!() }

  /// Use `std::io::Error::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::io::Error::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::io::Error::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::io::Error::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::io::Error::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
