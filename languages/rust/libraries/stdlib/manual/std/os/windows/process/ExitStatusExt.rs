use std::os::windows::process::ExitStatusExt;

/// Windows-specific extensions to process::ExitStatus.
impl ExitStatusExt {

  /// Creates a new ExitStatus from the raw underlying u32 return value of a process.
  pub fn from_raw(raw: u32) -> Self { unimplemented!() }

}
