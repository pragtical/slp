use std::fs::DirEntry;

/// Entries returned by the ReadDir iterator.
impl DirEntry {

  /// Use `std::fs::DirEntry::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::DirEntry::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Returns the file name of this directory entry without any leading path component(s).
  pub fn file_name(&self) -> OsString { unimplemented!() }

  /// Use `std::fs::DirEntry::file_name_ref(&self)` to obtain `&OsStr`.
  pub fn file_name_ref(&self) -> &OsStr { unimplemented!() }

  /// Returns the file type for the file that this entry points at.
  pub fn file_type(&self) -> Result<FileType> { unimplemented!() }

  /// Use `std::fs::DirEntry::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::fs::DirEntry::ino(&self)` to obtain `u64`.
  pub fn ino(&self) -> u64 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the metadata for the file that this entry points at.
  pub fn metadata(&self) -> Result<Metadata> { unimplemented!() }

  /// Returns the full path to the file that this entry represents.
  pub fn path(&self) -> PathBuf { unimplemented!() }

  /// Use `std::fs::DirEntry::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::DirEntry::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::DirEntry::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
