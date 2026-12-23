use std::net::SocketAddrV4;

/// An IPv4 socket address.
impl SocketAddrV4 {

  /// Use `std::net::SocketAddrV4::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::SocketAddrV4::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::SocketAddrV4::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddrV4::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::net::SocketAddrV4::clone(&self)` to obtain `SocketAddrV4`.
  pub fn clone(&self) -> SocketAddrV4 { unimplemented!() }

  /// Use `std::net::SocketAddrV4::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV4::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV4::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV4::cmp(&self, other: &SocketAddrV4)` to obtain `Ordering`.
  pub fn cmp(&self, other: &SocketAddrV4) -> Ordering { unimplemented!() }

  /// Use `std::net::SocketAddrV4::eq(&self, other: &SocketAddrV4)` to obtain `bool`.
  pub fn eq(&self, other: &SocketAddrV4) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV4::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a SocketAddrV4 into a SocketAddr::V4.
  pub fn from(sock4: SocketAddrV4) -> SocketAddr { unimplemented!() }

  /// Use `std::net::SocketAddrV4::from_str(s: &str)` to obtain `Result<SocketAddrV4, AddrParseError>`.
  pub fn from_str(s: &str) -> Result<SocketAddrV4, AddrParseError> { unimplemented!() }

  /// Use `std::net::SocketAddrV4::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV4::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV4::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV4::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the IP address associated with this socket address.
  pub fn ip(&self) -> &Ipv4Addr { unimplemented!() }

  /// Use `std::net::SocketAddrV4::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV4::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddrV4::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddrV4::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddrV4::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new socket address from an IPv4 address and a port number.
  pub fn new(ip: Ipv4Addr, port: u16) -> SocketAddrV4 { unimplemented!() }

  /// Parse an IPv4 socket address from a slice of bytes.
  pub fn parse_ascii(b: &[u8]) -> Result<SocketAddrV4, AddrParseError> { unimplemented!() }

  /// Use `std::net::SocketAddrV4::partial_cmp(&self, other: &SocketAddrV4)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &SocketAddrV4) -> Option<Ordering> { unimplemented!() }

  /// Returns the port number associated with this socket address.
  pub fn port(&self) -> u16 { unimplemented!() }

  /// Changes the IP address associated with this socket address.
  pub fn set_ip(&mut self, new_ip: Ipv4Addr) -> () { unimplemented!() }

  /// Changes the port number associated with this socket address.
  pub fn set_port(&mut self, new_port: u16) -> () { unimplemented!() }

  /// Use `std::net::SocketAddrV4::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::net::SocketAddrV4::to_socket_addrs(&self)` to obtain `Result<IntoIter<SocketAddr>>`.
  pub fn to_socket_addrs(&self) -> Result<IntoIter<SocketAddr>> { unimplemented!() }

  /// Use `std::net::SocketAddrV4::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::net::SocketAddrV4::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::SocketAddrV4::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::net::SocketAddrV4::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
