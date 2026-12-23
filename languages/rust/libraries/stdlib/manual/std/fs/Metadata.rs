use std::fs::Metadata;

/// Metadata information about a file.
impl Metadata {

  /// Returns the last access time of this metadata.
  pub fn accessed(&self) -> Result<SystemTime> { unimplemented!() }

  /// Use `std::fs::Metadata::as_raw_stat(&self)` to obtain `&stat`.
  pub fn as_raw_stat(&self) -> &stat { unimplemented!() }

  /// Use `std::fs::Metadata::atime(&self)` to obtain `i64`.
  pub fn atime(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::atime_nsec(&self)` to obtain `i64`.
  pub fn atime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::blksize(&self)` to obtain `u64`.
  pub fn blksize(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::blocks(&self)` to obtain `u64`.
  pub fn blocks(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::fs::Metadata::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::fs::Metadata::change_time(&self)` to obtain `Option<u64>`.
  pub fn change_time(&self) -> Option<u64> { unimplemented!() }

  /// Use `std::fs::Metadata::clone(&self)` to obtain `Self`.
  pub fn clone(&self) -> Self { unimplemented!() }

  /// Use `std::fs::Metadata::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::fs::Metadata::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::fs::Metadata::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Returns the creation time listed in this metadata.
  pub fn created(&self) -> Result<SystemTime> { unimplemented!() }

  /// Use `std::fs::Metadata::creation_time(&self)` to obtain `u64`.
  pub fn creation_time(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::ctime(&self)` to obtain `i64`.
  pub fn ctime(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::ctime_nsec(&self)` to obtain `i64`.
  pub fn ctime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::dev(&self)` to obtain `u64`.
  pub fn dev(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::file_attributes(&self)` to obtain `u32`.
  pub fn file_attributes(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::file_index(&self)` to obtain `Option<u64>`.
  pub fn file_index(&self) -> Option<u64> { unimplemented!() }

  /// Use `std::fs::Metadata::file_size(&self)` to obtain `u64`.
  pub fn file_size(&self) -> u64 { unimplemented!() }

  /// Returns the file type for this metadata.
  pub fn file_type(&self) -> FileType { unimplemented!() }

  /// Use `std::fs::Metadata::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Use `std::fs::Metadata::gid(&self)` to obtain `u32`.
  pub fn gid(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::ino(&self)` to obtain `u64`.
  pub fn ino(&self) -> u64 { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if this metadata is for a directory. The result is mutually exclusive to the result of Metadata::is_file, and will be false for symlink metadata obtained from symlink_metadata.
  pub fn is_dir(&self) -> bool { unimplemented!() }

  /// Returns true if this metadata is for a regular file. The result is mutually exclusive to the result of Metadata::is_dir, and will be false for symlink metadata obtained from symlink_metadata.
  pub fn is_file(&self) -> bool { unimplemented!() }

  /// Returns true if this metadata is for a symbolic link.
  pub fn is_symlink(&self) -> bool { unimplemented!() }

  /// Use `std::fs::Metadata::last_access_time(&self)` to obtain `u64`.
  pub fn last_access_time(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::last_write_time(&self)` to obtain `u64`.
  pub fn last_write_time(&self) -> u64 { unimplemented!() }

  /// Returns the size of the file, in bytes, this metadata is for.
  pub fn len(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::mode(&self)` to obtain `u32`.
  pub fn mode(&self) -> u32 { unimplemented!() }

  /// Returns the last modification time listed in this metadata.
  pub fn modified(&self) -> Result<SystemTime> { unimplemented!() }

  /// Use `std::fs::Metadata::mtime(&self)` to obtain `i64`.
  pub fn mtime(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::mtime_nsec(&self)` to obtain `i64`.
  pub fn mtime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::nlink(&self)` to obtain `u64`.
  pub fn nlink(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::number_of_links(&self)` to obtain `Option<u32>`.
  pub fn number_of_links(&self) -> Option<u32> { unimplemented!() }

  /// Returns the permissions of the file this metadata is for.
  pub fn permissions(&self) -> Permissions { unimplemented!() }

  /// Use `std::fs::Metadata::rdev(&self)` to obtain `u64`.
  pub fn rdev(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::size(&self)` to obtain `u64`.
  pub fn size(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_atime(&self)` to obtain `i64`.
  pub fn st_atime(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_atime_nsec(&self)` to obtain `i64`.
  pub fn st_atime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_birthtime(&self)` to obtain `i64`.
  pub fn st_birthtime(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_birthtime_nsec(&self)` to obtain `i64`.
  pub fn st_birthtime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_blksize(&self)` to obtain `u64`.
  pub fn st_blksize(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_blocks(&self)` to obtain `u64`.
  pub fn st_blocks(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_ctime(&self)` to obtain `i64`.
  pub fn st_ctime(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_ctime_nsec(&self)` to obtain `i64`.
  pub fn st_ctime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_dev(&self)` to obtain `u64`.
  pub fn st_dev(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_flags(&self)` to obtain `u32`.
  pub fn st_flags(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::st_gen(&self)` to obtain `u32`.
  pub fn st_gen(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::st_gid(&self)` to obtain `u32`.
  pub fn st_gid(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::st_ino(&self)` to obtain `u64`.
  pub fn st_ino(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_lspare(&self)` to obtain `u32`.
  pub fn st_lspare(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::st_mode(&self)` to obtain `u32`.
  pub fn st_mode(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::st_mtime(&self)` to obtain `i64`.
  pub fn st_mtime(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_mtime_nsec(&self)` to obtain `i64`.
  pub fn st_mtime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_nlink(&self)` to obtain `u64`.
  pub fn st_nlink(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_rdev(&self)` to obtain `u64`.
  pub fn st_rdev(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_size(&self)` to obtain `u64`.
  pub fn st_size(&self) -> u64 { unimplemented!() }

  /// Use `std::fs::Metadata::st_uid(&self)` to obtain `u32`.
  pub fn st_uid(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::fs::Metadata::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::fs::Metadata::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::fs::Metadata::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::fs::Metadata::uid(&self)` to obtain `u32`.
  pub fn uid(&self) -> u32 { unimplemented!() }

  /// Use `std::fs::Metadata::volume_serial_number(&self)` to obtain `Option<u32>`.
  pub fn volume_serial_number(&self) -> Option<u32> { unimplemented!() }

}
