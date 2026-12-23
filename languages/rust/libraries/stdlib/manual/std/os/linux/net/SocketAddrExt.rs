use std::os::linux::net::SocketAddrExt;

/// Platform-specific extensions to SocketAddr.
impl SocketAddrExt {

  /// Returns the contents of this address if it is in the abstract namespace.
  pub fn as_abstract_name(&self) -> Option<&[u8]> { unimplemented!() }

  /// Creates a Unix socket address in the abstract namespace.
  pub fn from_abstract_name(name: N) -> Result<SocketAddr>where N: AsRef<[u8]>, { unimplemented!() }

}
