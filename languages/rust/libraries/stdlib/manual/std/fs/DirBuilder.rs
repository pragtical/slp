use std::fs::DirBuilder;

/// A builder used to create directories in various manners.
impl DirBuilder {

  /// Use `std::fs::DirBuilder::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::DirBuilder::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Creates the specified directory with the options configured in this builder.
  pub fn create(&self, path: P) -> Result<()> { unimplemented!() }

  /// Use `std::fs::DirBuilder::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fs::DirBuilder::mode(&mut self, mode: u32)` to obtain `&mut DirBuilder`.
  pub fn mode(&mut self, mode: u32) -> &mut DirBuilder { unimplemented!() }

  /// Creates a new set of options with default mode/security settings for all platforms and also non-recursive.
  pub fn new() -> DirBuilder { unimplemented!() }

  /// Indicates that directories should be created recursively, creating all parent directories. Parents that do not exist are created with the same security and permissions settings.
  pub fn recursive(&mut self, recursive: bool) -> &mut Self { unimplemented!() }

  /// Use `std::fs::DirBuilder::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::DirBuilder::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::DirBuilder::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
