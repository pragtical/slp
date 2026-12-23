use std::fs::Permissions;

/// Representation of the various permissions on a file.
impl Permissions {

  /// Use `std::fs::Permissions::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::Permissions::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fs::Permissions::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::fs::Permissions::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::fs::Permissions::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::fs::Permissions::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::fs::Permissions::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::fs::Permissions::file_attributes(&self)` to obtain `u32`.
  pub fn file_attributes(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Permissions::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::fs::Permissions::from_file_attributes(mask: u32)` to obtain `Self`.
  pub fn from_file_attributes(mask: u32) -> Self { unimplemented!() }

  /// Use `std::fs::Permissions::from_mode(mode: u32)` to obtain `Permissions`.
  pub fn from_mode(mode: u32) -> Permissions { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fs::Permissions::mode(&self)` to obtain `u32`.
  pub fn mode(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Permissions::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns true if these permissions describe a readonly (unwritable) file.
  pub fn readonly(&self) -> bool { unimplemented!() }

  /// Use `std::fs::Permissions::set_file_attributes(&mut self, mask: u32)` to obtain `()`.
  pub fn set_file_attributes(&mut self, mask: u32) -> () { unimplemented!() }

  /// Use `std::fs::Permissions::set_mode(&mut self, mode: u32)` to obtain `()`.
  pub fn set_mode(&mut self, mode: u32) -> () { unimplemented!() }

  /// Modifies the readonly flag for this set of permissions. If the readonly argument is true, using the resulting Permission will update file permissions to forbid writing. Conversely, if it’s false, using the resulting Permission will update file permissions to allow writing.
  pub fn set_readonly(&mut self, readonly: bool) -> () { unimplemented!() }

  /// Use `std::fs::Permissions::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::fs::Permissions::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::Permissions::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::Permissions::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
