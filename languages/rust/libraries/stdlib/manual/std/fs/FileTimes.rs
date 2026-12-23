use std::fs::FileTimes;

/// Representation of the various timestamps on a file.
impl FileTimes {

  /// Use `std::fs::FileTimes::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::FileTimes::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fs::FileTimes::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::fs::FileTimes::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::fs::FileTimes::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::fs::FileTimes::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::fs::FileTimes::default()` to obtain `Self`.
  pub fn default() -> Self { unimplemented!() }

  /// Use `std::fs::FileTimes::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Creates a new FileTimes with no times set.
  pub fn new() -> Self { unimplemented!() }

  /// Set the last access time of a file.
  pub fn set_accessed(self, t: SystemTime) -> Self { unimplemented!() }

  /// Use `std::fs::FileTimes::set_created(self, t: SystemTime)` to obtain `Self`.
  pub fn set_created(self, t: SystemTime) -> Self { unimplemented!() }

  /// Set the last modified time of a file.
  pub fn set_modified(self, t: SystemTime) -> Self { unimplemented!() }

  /// Use `std::fs::FileTimes::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::fs::FileTimes::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::FileTimes::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::FileTimes::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
