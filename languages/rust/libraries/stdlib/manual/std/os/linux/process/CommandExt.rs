use std::os::linux::process::CommandExt;

/// Os-specific extensions for Command
impl CommandExt {

  /// Sets whether a PidFd should be created for the Child spawned by this Command. By default, no pidfd will be created.
  pub fn create_pidfd(&mut self, val: bool) -> &mut Command { unimplemented!() }

}
