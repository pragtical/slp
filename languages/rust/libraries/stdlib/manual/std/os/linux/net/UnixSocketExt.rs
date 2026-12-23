use std::os::linux::net::UnixSocketExt;

/// Linux-specific functionality for AF_UNIX sockets UnixDatagram and UnixStream.
impl UnixSocketExt {

  /// Query the current setting of socket option SO_PASSCRED.
  pub fn passcred(&self) -> Result<bool> { unimplemented!() }

  /// Enable or disable socket option SO_PASSCRED.
  pub fn set_passcred(&self, passcred: bool) -> Result<()> { unimplemented!() }

}
