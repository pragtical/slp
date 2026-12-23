use std::sync::mpsc::RecvTimeoutError;

/// This enumeration is the list of possible errors that made recv_timeout unable to return data when called. This can occur with both a channel and a sync_channel.
impl RecvTimeoutError {

  /// Use `std::sync::mpsc::RecvTimeoutError::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::cause(&self)` to obtain `Option<&dyn Error>`.
  pub fn cause(&self) -> Option<&dyn Error> { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::description(&self)` to obtain `&str`.
  pub fn description(&self) -> &str { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Converts a RecvError into a RecvTimeoutError.
  pub fn from(err: RecvError) -> RecvTimeoutError { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::provide(&'a self, request: &mut Request<'a>)` to obtain `()`.
  pub fn provide(&'a self, request: &mut Request<'a>) -> () { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::source(&self)` to obtain `Option<&(dyn Error + 'static)>`.
  pub fn source(&self) -> Option<&(dyn Error + 'static)> { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::sync::mpsc::RecvTimeoutError::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
