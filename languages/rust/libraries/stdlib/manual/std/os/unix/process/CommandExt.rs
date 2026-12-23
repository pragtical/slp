use std::os::unix::process::CommandExt;

/// Unix-specific extensions to the process::Command builder.
impl CommandExt {

  /// Set executable argument
  pub fn arg0(&mut self, arg: S) -> &mut Commandwhere S: AsRef<OsStr>, { unimplemented!() }

  /// Schedules a closure to be run just before the exec function is invoked.
  pub fn before_exec(&mut self, f: F) -> &mut Commandwhere F: FnMut() -> Result<()> + Send + Sync + 'static, { unimplemented!() }

  /// Set the root of the child process. This calls chroot in the child process before executing the command.
  pub fn chroot(&mut self, dir: P) -> &mut Command { unimplemented!() }

  /// Performs all the required setup by this Command, followed by calling the execvp syscall.
  pub fn exec(&mut self) -> Error { unimplemented!() }

  /// Similar to uid, but sets the group ID of the child process. This has the same semantics as the uid field.
  pub fn gid(&mut self, id: u32) -> &mut Command { unimplemented!() }

  /// Sets the supplementary group IDs for the calling process. Translates to a setgroups call in the child process.
  pub fn groups(&mut self, groups: &[u32]) -> &mut Command { unimplemented!() }

  /// Schedules a closure to be run just before the exec function is invoked.
  pub fn pre_exec(&mut self, f: F) -> &mut Commandwhere F: FnMut() -> Result<()> + Send + Sync + 'static, { unimplemented!() }

  /// Sets the process group ID (PGID) of the child process. Equivalent to a setpgid call in the child process, but may be more efficient.
  pub fn process_group(&mut self, pgroup: i32) -> &mut Command { unimplemented!() }

  /// Schedules a closure to be run just before the exec function is invoked.
  pub fn setsid(&mut self, setsid: bool) -> &mut Command { unimplemented!() }

  /// Sets the child process’s user ID. This translates to a setuid call in the child process. Failure in the setuid call will cause the spawn to fail.
  pub fn uid(&mut self, id: u32) -> &mut Command { unimplemented!() }

}
