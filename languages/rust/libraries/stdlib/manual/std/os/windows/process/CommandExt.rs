use std::os::windows::process::CommandExt;

/// Windows-specific extensions to the process::Command builder.
impl CommandExt {

  /// When process::Command creates pipes, request that our side is always async.
  pub fn async_pipes(&mut self, always_async: bool) -> &mut Command { unimplemented!() }

  /// Sets the process creation flags to be passed to CreateProcess.
  pub fn creation_flags(&mut self, flags: u32) -> &mut Command { unimplemented!() }

  /// Places the child process on the desktop named desktop by setting the lpDesktop field of the STARTUPINFO passed to CreateProcess.
  pub fn desktop(&mut self, desktop: S) -> &mut Command { unimplemented!() }

  /// Forces all arguments to be wrapped in quote (") characters.
  pub fn force_quotes(&mut self, enabled: bool) -> &mut Command { unimplemented!() }

  /// If this flag is set to true, each inheritable handle in the calling process is inherited by the new process. If the flag is false, the handles are not inherited.
  pub fn inherit_handles(&mut self, inherit_handles: bool) -> &mut Command { unimplemented!() }

  /// Append literal text to the command line without any quoting or escaping.
  pub fn raw_arg(&mut self, text_to_append_as_is: S) -> &mut Command { unimplemented!() }

  /// Sets the field wShowWindow of STARTUPINFO that is passed to CreateProcess. Allowed values are the ones listed in https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-showwindow
  pub fn show_window(&mut self, cmd_show: u16) -> &mut Command { unimplemented!() }

  /// Executes the command as a child process with the given ProcThreadAttributeList, returning a handle to it.
  pub fn spawn_with_attributes( &mut self, attribute_list: &ProcThreadAttributeList<'_>, ) -> Result<Child> { unimplemented!() }

  /// When specified, sets the following flags on the STARTUPINFO struct before passing it to CreateProcess:
  pub fn startupinfo_force_feedback(&mut self, enabled: Option<bool>) -> &mut Command { unimplemented!() }

  /// When true, sets the STARTF_RUNFULLSCREEN flag on the STARTUPINFO struct before passing it to CreateProcess.
  pub fn startupinfo_fullscreen(&mut self, enabled: bool) -> &mut Command { unimplemented!() }

  /// When true, sets the STARTF_UNTRUSTEDSOURCE flag on the STARTUPINFO struct before passing it to CreateProcess.
  pub fn startupinfo_untrusted_source(&mut self, enabled: bool) -> &mut Command { unimplemented!() }

}
