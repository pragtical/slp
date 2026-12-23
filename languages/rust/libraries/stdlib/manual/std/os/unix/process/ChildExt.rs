use std::os::unix::process::ChildExt;

/// Sends a signal to a child process.
impl ChildExt {

  /// Forces the child process’s process group to exit.
  pub fn kill_process_group(&mut self) -> Result<()> { unimplemented!() }

  /// Sends a signal to a child process’s process group.
  pub fn send_process_group_signal(&self, signal: i32) -> Result<()> { unimplemented!() }

  /// Sends a signal to a child process.
  pub fn send_signal(&self, signal: i32) -> Result<()> { unimplemented!() }

}
