use std::os::linux::net::TcpStreamExt;

/// Os-specific extensions for TcpStream
impl TcpStreamExt {

  /// Gets the accept delay value of the TCP_DEFER_ACCEPT option.
  pub fn deferaccept(&self) -> Result<Duration> { unimplemented!() }

  /// Gets the value of the TCP_QUICKACK option on this socket.
  pub fn quickack(&self) -> Result<bool> { unimplemented!() }

  /// A socket listener will be awakened solely when data arrives.
  pub fn set_deferaccept(&self, accept: Duration) -> Result<()> { unimplemented!() }

  /// Enable or disable TCP_QUICKACK.
  pub fn set_quickack(&self, quickack: bool) -> Result<()> { unimplemented!() }

}
