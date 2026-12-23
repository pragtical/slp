use std::fs::FileType;

/// A structure representing a type of file with accessors for each file type. It is returned by Metadata::file_type method.
impl FileType {

  /// Use `std::fs::FileType::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::FileType::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fs::FileType::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::fs::FileType::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::fs::FileType::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::fs::FileType::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::fs::FileType::eq(&self, other: &Self)` to obtain `bool`.
  pub fn eq(&self, other: &Self) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::fs::FileType::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::fs::FileType::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Use `std::fs::FileType::is_block_device(&self)` to obtain `bool`.
  pub fn is_block_device(&self) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::is_char_device(&self)` to obtain `bool`.
  pub fn is_char_device(&self) -> bool { unimplemented!() }

  /// Tests whether this file type represents a directory. The result is mutually exclusive to the results of is_file and is_symlink; only zero or one of these tests may pass.
  pub fn is_dir(&self) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::is_fifo(&self)` to obtain `bool`.
  pub fn is_fifo(&self) -> bool { unimplemented!() }

  /// Tests whether this file type represents a regular file. The result is mutually exclusive to the results of is_dir and is_symlink; only zero or one of these tests may pass.
  pub fn is_file(&self) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::is_socket(&self)` to obtain `bool`.
  pub fn is_socket(&self) -> bool { unimplemented!() }

  /// Tests whether this file type represents a symbolic link. The result is mutually exclusive to the results of is_dir and is_file; only zero or one of these tests may pass.
  pub fn is_symlink(&self) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::is_symlink_dir(&self)` to obtain `bool`.
  pub fn is_symlink_dir(&self) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::is_symlink_file(&self)` to obtain `bool`.
  pub fn is_symlink_file(&self) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::fs::FileType::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::fs::FileType::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::FileType::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::FileType::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
