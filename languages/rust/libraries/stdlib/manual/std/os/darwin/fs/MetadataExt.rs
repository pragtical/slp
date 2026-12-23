use std::os::darwin::fs::MetadataExt;

/// OS-specific extensions to fs::Metadata.
impl MetadataExt {

  /// Gain a reference to the underlying stat structure which contains the raw information returned by the OS.
  pub fn as_raw_stat(&self) -> &stat { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_atime(&self)` to obtain `i64`.
  pub fn st_atime(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_atime_nsec(&self)` to obtain `i64`.
  pub fn st_atime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_birthtime(&self)` to obtain `i64`.
  pub fn st_birthtime(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_birthtime_nsec(&self)` to obtain `i64`.
  pub fn st_birthtime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_blksize(&self)` to obtain `u64`.
  pub fn st_blksize(&self) -> u64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_blocks(&self)` to obtain `u64`.
  pub fn st_blocks(&self) -> u64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_ctime(&self)` to obtain `i64`.
  pub fn st_ctime(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_ctime_nsec(&self)` to obtain `i64`.
  pub fn st_ctime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_dev(&self)` to obtain `u64`.
  pub fn st_dev(&self) -> u64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_flags(&self)` to obtain `u32`.
  pub fn st_flags(&self) -> u32 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_gen(&self)` to obtain `u32`.
  pub fn st_gen(&self) -> u32 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_gid(&self)` to obtain `u32`.
  pub fn st_gid(&self) -> u32 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_ino(&self)` to obtain `u64`.
  pub fn st_ino(&self) -> u64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_lspare(&self)` to obtain `u32`.
  pub fn st_lspare(&self) -> u32 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_mode(&self)` to obtain `u32`.
  pub fn st_mode(&self) -> u32 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_mtime(&self)` to obtain `i64`.
  pub fn st_mtime(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_mtime_nsec(&self)` to obtain `i64`.
  pub fn st_mtime_nsec(&self) -> i64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_nlink(&self)` to obtain `u64`.
  pub fn st_nlink(&self) -> u64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_rdev(&self)` to obtain `u64`.
  pub fn st_rdev(&self) -> u64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_size(&self)` to obtain `u64`.
  pub fn st_size(&self) -> u64 { unimplemented!() }

  /// Use `std::os::darwin::fs::MetadataExt::st_uid(&self)` to obtain `u32`.
  pub fn st_uid(&self) -> u32 { unimplemented!() }

}
