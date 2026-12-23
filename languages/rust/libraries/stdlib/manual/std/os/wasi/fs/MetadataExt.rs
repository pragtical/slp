use std::os::wasi::fs::MetadataExt;

/// WASI-specific extensions to fs::Metadata.
impl MetadataExt {

  /// Returns the st_dev field of the internal filestat_t
  pub fn dev(&self) -> u64 { unimplemented!() }

  /// Returns the st_ino field of the internal filestat_t
  pub fn ino(&self) -> u64 { unimplemented!() }

  /// Returns the st_nlink field of the internal filestat_t
  pub fn nlink(&self) -> u64 { unimplemented!() }

}
