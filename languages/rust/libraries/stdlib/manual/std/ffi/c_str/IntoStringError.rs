use std::ffi::c_str::IntoStringError;

/// An error indicating invalid UTF-8 when converting a CString into a String.
impl IntoStringError {

  /// Use `std::ffi::c_str::IntoStringError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::clone(&self)` to obtain `IntoStringError`.
  pub fn clone(&self) -> IntoStringError { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::eq(&self, other: &IntoStringError)` to obtain `bool`.
  pub fn eq(&self, other: &IntoStringError) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Consumes this error, returning original CString which generated the error.
  pub fn into_cstring(self) -> CString { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ffi::c_str::IntoStringError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Access the underlying UTF-8 error that was the cause of this error.
  pub fn utf8_error(&self) -> Utf8Error { unimplemented!() }

}
