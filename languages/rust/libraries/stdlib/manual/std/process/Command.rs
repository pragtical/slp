use std::process::Command;

/// A process builder, providing fine-grained control over how a new process should be spawned.
impl Command {

  /// Adds an argument to pass to the program.
  pub fn arg(&mut self, arg: S) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::arg0(&mut self, arg: S)` to obtain `&mut Commandwhere S: AsRef<OsStr>,`.
  pub fn arg0(&mut self, arg: S) -> &mut Commandwhere S: AsRef<OsStr>, { unimplemented!() }

  /// Adds multiple arguments to pass to the program.
  pub fn args(&mut self, args: I) -> &mut Commandwhere I: IntoIterator<Item = S>, S: AsRef<OsStr>, { unimplemented!() }

  /// Use `std::process::Command::async_pipes(&mut self, always_async: bool)` to obtain `&mut Command`.
  pub fn async_pipes(&mut self, always_async: bool) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::before_exec(&mut self, f: F)` to obtain `&mut Commandwhere F: FnMut() -> Result<()> + Send + Sync + 'static,`.
  pub fn before_exec(&mut self, f: F) -> &mut Commandwhere F: FnMut() -> Result<()> + Send + Sync + 'static, { unimplemented!() }

  /// Use `std::process::Command::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::process::Command::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::process::Command::chroot(&mut self, dir: P)` to obtain `&mut Command`.
  pub fn chroot(&mut self, dir: P) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::create_pidfd(&mut self, val: bool)` to obtain `&mut Command`.
  pub fn create_pidfd(&mut self, val: bool) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::creation_flags(&mut self, flags: u32)` to obtain `&mut Command`.
  pub fn creation_flags(&mut self, flags: u32) -> &mut Command { unimplemented!() }

  /// Sets the working directory for the child process.
  pub fn current_dir(&mut self, dir: P) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::desktop(&mut self, desktop: S)` to obtain `&mut Command`.
  pub fn desktop(&mut self, desktop: S) -> &mut Command { unimplemented!() }

  /// Inserts or updates an explicit environment variable mapping.
  pub fn env(&mut self, key: K, val: V) -> &mut Commandwhere K: AsRef<OsStr>, V: AsRef<OsStr>, { unimplemented!() }

  /// Clears all explicitly set environment variables and prevents inheriting any parent process environment variables.
  pub fn env_clear(&mut self) -> &mut Command { unimplemented!() }

  /// Removes an explicitly set environment variable and prevents inheriting it from a parent process.
  pub fn env_remove(&mut self, key: K) -> &mut Command { unimplemented!() }

  /// Inserts or updates multiple explicit environment variable mappings.
  pub fn envs(&mut self, vars: I) -> &mut Commandwhere I: IntoIterator<Item = (K, V)>, K: AsRef<OsStr>, V: AsRef<OsStr>, { unimplemented!() }

  /// Use `std::process::Command::exec(&mut self)` to obtain `Error`.
  pub fn exec(&mut self) -> Error { unimplemented!() }

  /// Format the program and arguments of a Command for display. Any non-utf8 data is lossily converted using the utf8 replacement character.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result { unimplemented!() }

  /// Use `std::process::Command::force_quotes(&mut self, enabled: bool)` to obtain `&mut Command`.
  pub fn force_quotes(&mut self, enabled: bool) -> &mut Command { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Returns an iterator of the arguments that will be passed to the program.
  pub fn get_args(&self) -> CommandArgs<'_> ⓘ { unimplemented!() }

  /// Returns the working directory for the child process.
  pub fn get_current_dir(&self) -> Option<&Path> { unimplemented!() }

  /// Returns whether the environment will be cleared for the child process.
  pub fn get_env_clear(&self) -> bool { unimplemented!() }

  /// Returns an iterator of the environment variables explicitly set for the child process.
  pub fn get_envs(&self) -> CommandEnvs<'_> ⓘ { unimplemented!() }

  /// Returns the path to the program that was given to Command::new.
  pub fn get_program(&self) -> &OsStr { unimplemented!() }

  /// Returns an iterator of the environment variables that will be set when the process is spawned.
  pub fn get_resolved_envs(&self) -> CommandResolvedEnvs ⓘ { unimplemented!() }

  /// Use `std::process::Command::gid(&mut self, id: u32)` to obtain `&mut Command`.
  pub fn gid(&mut self, id: u32) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::groups(&mut self, groups: &[u32])` to obtain `&mut Command`.
  pub fn groups(&mut self, groups: &[u32]) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::inherit_handles(&mut self, inherit_handles: bool)` to obtain `&mut Command`.
  pub fn inherit_handles(&mut self, inherit_handles: bool) -> &mut Command { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Constructs a new Command for launching the program at path program, with the following default configuration:
  pub fn new(program: S) -> Command { unimplemented!() }

  /// Executes the command as a child process, waiting for it to finish and collecting all of its output.
  pub fn output(&mut self) -> Result<Output> { unimplemented!() }

  /// Use `std::process::Command::pre_exec(&mut self, f: F)` to obtain `&mut Commandwhere F: FnMut() -> Result<()> + Send + Sync + 'static,`.
  pub fn pre_exec(&mut self, f: F) -> &mut Commandwhere F: FnMut() -> Result<()> + Send + Sync + 'static, { unimplemented!() }

  /// Use `std::process::Command::process_group(&mut self, pgroup: i32)` to obtain `&mut Command`.
  pub fn process_group(&mut self, pgroup: i32) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::raw_arg(&mut self, raw_text: S)` to obtain `&mut Command`.
  pub fn raw_arg(&mut self, raw_text: S) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::setsid(&mut self, setsid: bool)` to obtain `&mut Command`.
  pub fn setsid(&mut self, setsid: bool) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::show_window(&mut self, cmd_show: u16)` to obtain `&mut Command`.
  pub fn show_window(&mut self, cmd_show: u16) -> &mut Command { unimplemented!() }

  /// Executes the command as a child process, returning a handle to it.
  pub fn spawn(&mut self) -> Result<Child> { unimplemented!() }

  /// Use `std::process::Command::spawn_with_attributes( &mut self, attribute_list: &ProcThreadAttributeList<'_>, )` to obtain `Result<Child>`.
  pub fn spawn_with_attributes( &mut self, attribute_list: &ProcThreadAttributeList<'_>, ) -> Result<Child> { unimplemented!() }

  /// Use `std::process::Command::startupinfo_force_feedback(&mut self, enabled: Option<bool>)` to obtain `&mut Command`.
  pub fn startupinfo_force_feedback(&mut self, enabled: Option<bool>) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::startupinfo_fullscreen(&mut self, enabled: bool)` to obtain `&mut Command`.
  pub fn startupinfo_fullscreen(&mut self, enabled: bool) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::startupinfo_untrusted_source(&mut self, enabled: bool)` to obtain `&mut Command`.
  pub fn startupinfo_untrusted_source(&mut self, enabled: bool) -> &mut Command { unimplemented!() }

  /// Executes a command as a child process, waiting for it to finish and collecting its status.
  pub fn status(&mut self) -> Result<ExitStatus> { unimplemented!() }

  /// Configuration for the child process’s standard error (stderr) handle.
  pub fn stderr(&mut self, cfg: T) -> &mut Command { unimplemented!() }

  /// Configuration for the child process’s standard input (stdin) handle.
  pub fn stdin(&mut self, cfg: T) -> &mut Command { unimplemented!() }

  /// Configuration for the child process’s standard output (stdout) handle.
  pub fn stdout(&mut self, cfg: T) -> &mut Command { unimplemented!() }

  /// Use `std::process::Command::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::process::Command::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::process::Command::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Use `std::process::Command::uid(&mut self, id: u32)` to obtain `&mut Command`.
  pub fn uid(&mut self, id: u32) -> &mut Command { unimplemented!() }

}
