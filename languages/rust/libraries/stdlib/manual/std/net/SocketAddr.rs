use std::net::SocketAddr;

/// An internet socket address, either IPv4 or IPv6.
impl SocketAddr {

  /// Use `std::net::SocketAddr::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::SocketAddr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::SocketAddr::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddr::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::net::SocketAddr::clone(&self)` to obtain `SocketAddr`.
  pub fn clone(&self) -> SocketAddr { unimplemented!() }

  /// Use `std::net::SocketAddr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::net::SocketAddr::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::net::SocketAddr::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::net::SocketAddr::cmp(&self, other: &SocketAddr)` to obtain `Ordering`.
  pub fn cmp(&self, other: &SocketAddr) -> Ordering { unimplemented!() }

  /// Use `std::net::SocketAddr::eq(&self, other: &SocketAddr)` to obtain `bool`.
  pub fn eq(&self, other: &SocketAddr) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddr::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Converts a tuple struct (Into<IpAddr>, u16) into a SocketAddr.
  pub fn from(pieces: (I, u16)) -> SocketAddr { unimplemented!() }

  /// Use `std::net::SocketAddr::from_str(s: &str)` to obtain `Result<SocketAddr, AddrParseError>`.
  pub fn from_str(s: &str) -> Result<SocketAddr, AddrParseError> { unimplemented!() }

  /// Use `std::net::SocketAddr::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddr::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddr::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::net::SocketAddr::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns the IP address associated with this socket address.
  pub fn ip(&self) -> IpAddr { unimplemented!() }

  /// Returns true if the IP address in this SocketAddr is an IPv4 address, and false otherwise.
  pub fn is_ipv4(&self) -> bool { unimplemented!() }

  /// Returns true if the IP address in this SocketAddr is an IPv6 address, and false otherwise.
  pub fn is_ipv6(&self) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddr::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddr::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::SocketAddr::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddr::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::SocketAddr::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new socket address from an IP address and a port number.
  pub fn new(ip: IpAddr, port: u16) -> SocketAddr { unimplemented!() }

  /// Parse a socket address from a slice of bytes.
  pub fn parse_ascii(b: &[u8]) -> Result<SocketAddr, AddrParseError> { unimplemented!() }

  /// Use `std::net::SocketAddr::partial_cmp(&self, other: &SocketAddr)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &SocketAddr) -> Option<Ordering> { unimplemented!() }

  /// Returns the port number associated with this socket address.
  pub fn port(&self) -> u16 { unimplemented!() }

  /// Changes the IP address associated with this socket address.
  pub fn set_ip(&mut self, new_ip: IpAddr) -> () { unimplemented!() }

  /// Changes the port number associated with this socket address.
  pub fn set_port(&mut self, new_port: u16) -> () { unimplemented!() }

  /// Use `std::net::SocketAddr::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::net::SocketAddr::to_socket_addrs(&self)` to obtain `Result<IntoIter<SocketAddr>>`.
  pub fn to_socket_addrs(&self) -> Result<IntoIter<SocketAddr>> { unimplemented!() }

  /// Use `std::net::SocketAddr::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::net::SocketAddr::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::SocketAddr::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::net::SocketAddr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the unspecified socket address for the same IP version.
  pub fn unspecified_from(this: SocketAddr) -> SocketAddr { unimplemented!() }

}
