use std::fs::OpenOptions;

/// Options and flags which can be used to configure how a file is opened.
impl OpenOptions {

  /// Use `std::fs::OpenOptions::access_mode(&mut self, access: u32)` to obtain `&mut OpenOptions`.
  pub fn access_mode(&mut self, access: u32) -> &mut OpenOptions { unimplemented!() }

  /// Sets the option for the append mode.
  pub fn append(&mut self, append: bool) -> &mut Self { unimplemented!() }

  /// Use `std::fs::OpenOptions::attributes(&mut self, attributes: u32)` to obtain `&mut OpenOptions`.
  pub fn attributes(&mut self, attributes: u32) -> &mut OpenOptions { unimplemented!() }

  /// Use `std::fs::OpenOptions::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::OpenOptions::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fs::OpenOptions::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::fs::OpenOptions::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::fs::OpenOptions::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::fs::OpenOptions::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Sets the option to create a new file, or open it if it already exists.
  pub fn create(&mut self, create: bool) -> &mut Self { unimplemented!() }

  /// Sets the option to create a new file, failing if it already exists.
  pub fn create_new(&mut self, create_new: bool) -> &mut Self { unimplemented!() }

  /// Use `std::fs::OpenOptions::custom_flags(&mut self, flags: i32)` to obtain `&mut OpenOptions`.
  pub fn custom_flags(&mut self, flags: i32) -> &mut OpenOptions { unimplemented!() }

  /// Use `std::fs::OpenOptions::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::fs::OpenOptions::freeze_last_access_time(&mut self, freeze: bool)` to obtain `&mut Self`.
  pub fn freeze_last_access_time(&mut self, freeze: bool) -> &mut Self { unimplemented!() }

  /// Use `std::fs::OpenOptions::freeze_last_write_time(&mut self, freeze: bool)` to obtain `&mut Self`.
  pub fn freeze_last_write_time(&mut self, freeze: bool) -> &mut Self { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fs::OpenOptions::mode(&mut self, mode: u32)` to obtain `&mut OpenOptions`.
  pub fn mode(&mut self, mode: u32) -> &mut OpenOptions { unimplemented!() }

  /// Creates a blank new set of options ready for configuration.
  pub fn new() -> Self { unimplemented!() }

  /// Opens a file at path with the options specified by self.
  pub fn open(&self, path: P) -> Result<File> { unimplemented!() }

  /// Sets the option for read access.
  pub fn read(&mut self, read: bool) -> &mut Self { unimplemented!() }

  /// Use `std::fs::OpenOptions::security_qos_flags(&mut self, flags: u32)` to obtain `&mut OpenOptions`.
  pub fn security_qos_flags(&mut self, flags: u32) -> &mut OpenOptions { unimplemented!() }

  /// Use `std::fs::OpenOptions::share_mode(&mut self, share: u32)` to obtain `&mut OpenOptions`.
  pub fn share_mode(&mut self, share: u32) -> &mut OpenOptions { unimplemented!() }

  /// Use `std::fs::OpenOptions::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Sets the option for truncating a previous file.
  pub fn truncate(&mut self, truncate: bool) -> &mut Self { unimplemented!() }

  /// Use `std::fs::OpenOptions::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::OpenOptions::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::OpenOptions::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Sets the option for write access.
  pub fn write(&mut self, write: bool) -> &mut Self { unimplemented!() }

}
