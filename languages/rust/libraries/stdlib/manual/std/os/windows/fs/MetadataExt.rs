use std::os::windows::fs::MetadataExt;

/// Windows-specific extensions to fs::Metadata.
impl MetadataExt {

  /// Returns the value of the ChangeTime fields of this metadata.
  pub fn change_time(&self) -> Option<u64> { unimplemented!() }

  /// Returns the value of the ftCreationTime field of this metadata.
  pub fn creation_time(&self) -> u64 { unimplemented!() }

  /// Returns the value of the dwFileAttributes field of this metadata.
  pub fn file_attributes(&self) -> u32 { unimplemented!() }

  /// Returns the value of the nFileIndex fields of this metadata.
  pub fn file_index(&self) -> Option<u64> { unimplemented!() }

  /// Returns the value of the nFileSize fields of this metadata.
  pub fn file_size(&self) -> u64 { unimplemented!() }

  /// Returns the value of the ftLastAccessTime field of this metadata.
  pub fn last_access_time(&self) -> u64 { unimplemented!() }

  /// Returns the value of the ftLastWriteTime field of this metadata.
  pub fn last_write_time(&self) -> u64 { unimplemented!() }

  /// Returns the value of the nNumberOfLinks field of this metadata.
  pub fn number_of_links(&self) -> Option<u32> { unimplemented!() }

  /// Returns the value of the dwVolumeSerialNumber field of this metadata.
  pub fn volume_serial_number(&self) -> Option<u32> { unimplemented!() }

}
