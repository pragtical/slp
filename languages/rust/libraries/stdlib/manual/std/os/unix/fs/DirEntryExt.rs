use std::os::unix::fs::DirEntryExt;

/// Unix-specific extension methods for fs::DirEntry.
impl DirEntryExt {

  /// Returns the underlying d_ino field in the contained dirent structure.
  pub fn ino(&self) -> u64 { unimplemented!() }

}
