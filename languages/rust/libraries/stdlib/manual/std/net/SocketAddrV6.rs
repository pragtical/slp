use std::net::SocketAddrV6;

/// An IPv6 socket address.
impl SocketAddrV6 {

  /// Use `std::net::SocketAddrV6::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::SocketAddrV6::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::SocketAddrV6::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddrV6::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::net::SocketAddrV6::clone(&self)` to obtain `SocketAddrV6`.
  pub fn clone(&self) -> SocketAddrV6 { unimplemented!() }

  /// Use `std::net::SocketAddrV6::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV6::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV6::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV6::cmp(&self, other: &SocketAddrV6)` to obtain `Ordering`.
  pub fn cmp(&self, other: &SocketAddrV6) -> Ordering { unimplemented!() }

  /// Use `std::net::SocketAddrV6::eq(&self, other: &SocketAddrV6)` to obtain `bool`.
  pub fn eq(&self, other: &SocketAddrV6) -> bool { unimplemented!() }

  /// Returns the flow information associated with this address.
  pub fn flowinfo(&self) -> u32 { unimplemented!() }

  /// Use `std::net::SocketAddrV6::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a SocketAddrV6 into a SocketAddr::V6.
  pub fn from(sock6: SocketAddrV6) -> SocketAddr { unimplemented!() }

  /// Use `std::net::SocketAddrV6::from_str(s: &str)` to obtain `Result<SocketAddrV6, AddrParseError>`.
  pub fn from_str(s: &str) -> Result<SocketAddrV6, AddrParseError> { unimplemented!() }

  /// Use `std::net::SocketAddrV6::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV6::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV6::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV6::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the IP address associated with this socket address.
  pub fn ip(&self) -> &Ipv6Addr { unimplemented!() }

  /// Use `std::net::SocketAddrV6::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV6::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV6::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddrV6::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddrV6::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new socket address from an IPv6 address, a 16-bit port number, and the flowinfo and scope_id fields.
  pub fn new( ip: Ipv6Addr, port: u16, flowinfo: u32, scope_id: u32, ) -> SocketAddrV6 { unimplemented!() }

  /// Parse an IPv6 socket address from a slice of bytes.
  pub fn parse_ascii(b: &[u8]) -> Result<SocketAddrV6, AddrParseError> { unimplemented!() }

  /// Use `std::net::SocketAddrV6::partial_cmp(&self, other: &SocketAddrV6)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &SocketAddrV6) -> Option<Ordering> { unimplemented!() }

  /// Returns the port number associated with this socket address.
  pub fn port(&self) -> u16 { unimplemented!() }

  /// Returns the scope ID associated with this address.
  pub fn scope_id(&self) -> u32 { unimplemented!() }

  /// Changes the flow information associated with this socket address.
  pub fn set_flowinfo(&mut self, new_flowinfo: u32) -> () { unimplemented!() }

  /// Changes the IP address associated with this socket address.
  pub fn set_ip(&mut self, new_ip: Ipv6Addr) -> () { unimplemented!() }

  /// Changes the port number associated with this socket address.
  pub fn set_port(&mut self, new_port: u16) -> () { unimplemented!() }

  /// Changes the scope ID associated with this socket address.
  pub fn set_scope_id(&mut self, new_scope_id: u32) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV6::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::net::SocketAddrV6::to_socket_addrs(&self)` to obtain `Result<IntoIter<SocketAddr>>`.
  pub fn to_socket_addrs(&self) -> Result<IntoIter<SocketAddr>> { unimplemented!() }

  /// Use `std::net::SocketAddrV6::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::net::SocketAddrV6::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::SocketAddrV6::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::net::SocketAddrV6::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
