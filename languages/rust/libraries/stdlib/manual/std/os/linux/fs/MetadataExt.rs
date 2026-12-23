use std::os::linux::fs::MetadataExt;

/// OS-specific extensions to fs::Metadata.
impl MetadataExt {

  /// Gain a reference to the underlying stat structure which contains the raw information returned by the OS.
  pub fn as_raw_stat(&self) -> &stat { unimplemented!() }

  /// Returns the last access time of the file, in seconds since Unix Epoch.
  pub fn st_atime(&self) -> i64 { unimplemented!() }

  /// Returns the last access time of the file, in nanoseconds since st_atime.
  pub fn st_atime_nsec(&self) -> i64 { unimplemented!() }

  /// Returns the “preferred” block size for efficient filesystem I/O.
  pub fn st_blksize(&self) -> u64 { unimplemented!() }

  /// Returns the number of blocks allocated to the file, 512-byte units.
  pub fn st_blocks(&self) -> u64 { unimplemented!() }

  /// Returns the last status change time of the file, in seconds since Unix Epoch.
  pub fn st_ctime(&self) -> i64 { unimplemented!() }

  /// Returns the last status change time of the file, in nanoseconds since st_ctime.
  pub fn st_ctime_nsec(&self) -> i64 { unimplemented!() }

  /// Returns the device ID on which this file resides.
  pub fn st_dev(&self) -> u64 { unimplemented!() }

  /// Returns the group ID of the file owner.
  pub fn st_gid(&self) -> u32 { unimplemented!() }

  /// Returns the inode number.
  pub fn st_ino(&self) -> u64 { unimplemented!() }

  /// Returns the file type and mode.
  pub fn st_mode(&self) -> u32 { unimplemented!() }

  /// Returns the last modification time of the file, in seconds since Unix Epoch.
  pub fn st_mtime(&self) -> i64 { unimplemented!() }

  /// Returns the last modification time of the file, in nanoseconds since st_mtime.
  pub fn st_mtime_nsec(&self) -> i64 { unimplemented!() }

  /// Returns the number of hard links to file.
  pub fn st_nlink(&self) -> u64 { unimplemented!() }

  /// Returns the device ID that this file represents. Only relevant for special file.
  pub fn st_rdev(&self) -> u64 { unimplemented!() }

  /// Returns the size of the file (if it is a regular file or a symbolic link) in bytes.
  pub fn st_size(&self) -> u64 { unimplemented!() }

  /// Returns the user ID of the file owner.
  pub fn st_uid(&self) -> u32 { unimplemented!() }

}
