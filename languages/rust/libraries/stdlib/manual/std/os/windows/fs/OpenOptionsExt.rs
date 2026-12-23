use std::os::windows::fs::OpenOptionsExt;

/// Windows-specific extensions to fs::OpenOptions.
impl OpenOptionsExt {

  /// Overrides the dwDesiredAccess argument to the call to CreateFile with the specified value.
  pub fn access_mode(&mut self, access: u32) -> &mut Self { unimplemented!() }

  /// Sets the dwFileAttributes argument to the call to CreateFile2 to the specified value (or combines it with custom_flags and security_qos_flags to set the dwFlagsAndAttributes for CreateFile).
  pub fn attributes(&mut self, val: u32) -> &mut Self { unimplemented!() }

  /// Sets extra flags for the dwFileFlags argument to the call to CreateFile2 to the specified value (or combines it with attributes and security_qos_flags to set the dwFlagsAndAttributes for CreateFile).
  pub fn custom_flags(&mut self, flags: u32) -> &mut Self { unimplemented!() }

  /// Sets the dwSecurityQosFlags argument to the call to CreateFile2 to the specified value (or combines it with custom_flags and attributes to set the dwFlagsAndAttributes for CreateFile).
  pub fn security_qos_flags(&mut self, flags: u32) -> &mut Self { unimplemented!() }

  /// Overrides the dwShareMode argument to the call to CreateFile with the specified value.
  pub fn share_mode(&mut self, val: u32) -> &mut Self { unimplemented!() }

}
