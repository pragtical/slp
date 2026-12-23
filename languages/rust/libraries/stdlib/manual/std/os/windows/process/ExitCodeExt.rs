use std::os::windows::process::ExitCodeExt;

/// Windows-specific extensions to process::ExitCode.
impl ExitCodeExt {

  /// Creates a new ExitCode from the raw underlying u32 return value of a process.
  pub fn from_raw(raw: u32) -> Self { unimplemented!() }

}
