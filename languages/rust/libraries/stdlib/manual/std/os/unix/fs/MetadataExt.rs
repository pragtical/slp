use std::os::unix::fs::MetadataExt;

/// Unix-specific extensions to fs::Metadata.
impl MetadataExt {

  /// Returns the last access time of the file, in seconds since Unix Epoch.
  pub fn atime(&self) -> i64 { unimplemented!() }

  /// Returns the last access time of the file, in nanoseconds since atime.
  pub fn atime_nsec(&self) -> i64 { unimplemented!() }

  /// Returns the block size for filesystem I/O.
  pub fn blksize(&self) -> u64 { unimplemented!() }

  /// Returns the number of blocks allocated to the file, in 512-byte units.
  pub fn blocks(&self) -> u64 { unimplemented!() }

  /// Returns the last status change time of the file, in seconds since Unix Epoch.
  pub fn ctime(&self) -> i64 { unimplemented!() }

  /// Returns the last status change time of the file, in nanoseconds since ctime.
  pub fn ctime_nsec(&self) -> i64 { unimplemented!() }

  /// Returns the ID of the device containing the file.
  pub fn dev(&self) -> u64 { unimplemented!() }

  /// Returns the group ID of the owner of this file.
  pub fn gid(&self) -> u32 { unimplemented!() }

  /// Returns the inode number.
  pub fn ino(&self) -> u64 { unimplemented!() }

  /// Returns the rights applied to this file.
  pub fn mode(&self) -> u32 { unimplemented!() }

  /// Returns the last modification time of the file, in seconds since Unix Epoch.
  pub fn mtime(&self) -> i64 { unimplemented!() }

  /// Returns the last modification time of the file, in nanoseconds since mtime.
  pub fn mtime_nsec(&self) -> i64 { unimplemented!() }

  /// Returns the number of hard links pointing to this file.
  pub fn nlink(&self) -> u64 { unimplemented!() }

  /// Returns the device ID of this file (if it is a special one).
  pub fn rdev(&self) -> u64 { unimplemented!() }

  /// Returns the total size of this file in bytes.
  pub fn size(&self) -> u64 { unimplemented!() }

  /// Returns the user ID of the owner of this file.
  pub fn uid(&self) -> u32 { unimplemented!() }

}
