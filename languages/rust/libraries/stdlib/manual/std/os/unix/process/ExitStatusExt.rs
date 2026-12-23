use std::os::unix::process::ExitStatusExt;

/// Unix-specific extensions to ExitStatus and ExitStatusError.
impl ExitStatusExt {

  /// Whether the process was continued from a stopped status.
  pub fn continued(&self) -> bool { unimplemented!() }

  /// If the process was terminated by a signal, says whether it dumped core.
  pub fn core_dumped(&self) -> bool { unimplemented!() }

  /// Creates a new ExitStatus or ExitStatusError from the raw underlying integer status value from wait.
  pub fn from_raw(raw: i32) -> Self { unimplemented!() }

  /// Returns the underlying raw wait status.
  pub fn into_raw(self) -> i32 { unimplemented!() }

  /// If the process was terminated by a signal, returns that signal.
  pub fn signal(&self) -> Option<i32> { unimplemented!() }

  /// If the process was stopped by a signal, returns that signal.
  pub fn stopped_signal(&self) -> Option<i32> { unimplemented!() }

}
