use std::ffi::c_str::FromVecWithNulError;

/// An error indicating that a nul byte was not in the expected position.
impl FromVecWithNulError {

  /// Returns a slice of u8s bytes that were attempted to convert to a CString.
  pub fn as_bytes(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::clone(&self)` to obtain `FromVecWithNulError`.
  pub fn clone(&self) -> FromVecWithNulError { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::eq(&self, other: &FromVecWithNulError)` to obtain `bool`.
  pub fn eq(&self, other: &FromVecWithNulError) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the bytes that were attempted to convert to a CString.
  pub fn into_bytes(self) -> Vec<u8> ⓘ { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::ffi::c_str::FromVecWithNulError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
