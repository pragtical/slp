use std::os::wasi::fs::DirEntryExt;

/// WASI-specific extension methods for fs::DirEntry.
impl DirEntryExt {

  /// Returns the underlying d_ino field of the dirent_t
  pub fn ino(&self) -> u64 { unimplemented!() }

}
