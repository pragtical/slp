use std::os::windows::fs::FileTypeExt;

/// Windows-specific extensions to fs::FileType.
impl FileTypeExt {

  /// Returns true if this file type is a symbolic link that is also a directory.
  pub fn is_symlink_dir(&self) -> bool { unimplemented!() }

  /// Returns true if this file type is a symbolic link that is also a file.
  pub fn is_symlink_file(&self) -> bool { unimplemented!() }

}
