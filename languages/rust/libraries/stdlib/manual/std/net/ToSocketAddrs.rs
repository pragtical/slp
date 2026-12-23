use std::net::ToSocketAddrs;

/// A trait for objects which can be converted or resolved to one or more SocketAddr values.
impl ToSocketAddrs {

  /// Converts this object to an iterator of resolved SocketAddrs.
  pub fn to_socket_addrs(&self) -> Result<Self::Iter> { unimplemented!() }

}
