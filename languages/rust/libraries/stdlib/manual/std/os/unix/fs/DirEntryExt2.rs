use std::os::unix::fs::DirEntryExt2;

/// Unix-specific extension methods for fs::DirEntry.
impl DirEntryExt2 {

  /// Returns a reference to the underlying OsStr of this entry’s filename.
  pub fn file_name_ref(&self) -> &OsStr { unimplemented!() }

}
