use std::net::IpAddr;

/// An IP address, either IPv4 or IPv6.
impl IpAddr {

  /// Returns the eight-bit integers this address consists of as a slice.
  pub fn as_octets(&self) -> &[u8] ⓘ { unimplemented!() }

  /// Use `std::net::IpAddr::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::IpAddr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::IpAddr::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::IpAddr::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::net::IpAddr::clone(&self)` to obtain `IpAddr`.
  pub fn clone(&self) -> IpAddr { unimplemented!() }

  /// Use `std::net::IpAddr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::net::IpAddr::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::net::IpAddr::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::net::IpAddr::cmp(&self, other: &IpAddr)` to obtain `Ordering`.
  pub fn cmp(&self, other: &IpAddr) -> Ordering { unimplemented!() }

  /// Use `std::net::IpAddr::eq(&self, other: &IpAddr)` to obtain `bool`.
  pub fn eq(&self, other: &IpAddr) -> bool { unimplemented!() }

  /// Use `std::net::IpAddr::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Copies this address to a new IpAddr::V4.
  pub fn from(ipv4: Ipv4Addr) -> IpAddr { unimplemented!() }

  /// Use `std::net::IpAddr::from_str(s: &str)` to obtain `Result<IpAddr, AddrParseError>`.
  pub fn from_str(s: &str) -> Result<IpAddr, AddrParseError> { unimplemented!() }

  /// Use `std::net::IpAddr::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::IpAddr::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::IpAddr::hash(&self, state: &mut __H)` to obtain `()`.
  pub fn hash(&self, state: &mut __H) -> () { unimplemented!() }

  /// Use `std::net::IpAddr::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if this address is in a range designated for benchmarking.
  pub fn is_benchmarking(&self) -> bool { unimplemented!() }

  /// Returns true if this address is in a range designated for documentation.
  pub fn is_documentation(&self) -> bool { unimplemented!() }

  /// Returns true if the address appears to be globally routable.
  pub fn is_global(&self) -> bool { unimplemented!() }

  /// Returns true if this address is an IPv4 address, and false otherwise.
  pub fn is_ipv4(&self) -> bool { unimplemented!() }

  /// Returns true if this address is an IPv6 address, and false otherwise.
  pub fn is_ipv6(&self) -> bool { unimplemented!() }

  /// Returns true if this is a loopback address.
  pub fn is_loopback(&self) -> bool { unimplemented!() }

  /// Returns true if this is a multicast address.
  pub fn is_multicast(&self) -> bool { unimplemented!() }

  /// Returns true for the special ‘unspecified’ address.
  pub fn is_unspecified(&self) -> bool { unimplemented!() }

  /// Use `std::net::IpAddr::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::IpAddr::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::IpAddr::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::IpAddr::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::IpAddr::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Parse an IP address from a slice of bytes.
  pub fn parse_ascii(b: &[u8]) -> Result<IpAddr, AddrParseError> { unimplemented!() }

  /// Use `std::net::IpAddr::partial_cmp(&self, other: &IpAddr)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &IpAddr) -> Option<Ordering> { unimplemented!() }

  /// Converts this address to an IpAddr::V4 if it is an IPv4-mapped IPv6 address, otherwise returns self as-is.
  pub fn to_canonical(&self) -> IpAddr { unimplemented!() }

  /// Use `std::net::IpAddr::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::net::IpAddr::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::net::IpAddr::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::IpAddr::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::net::IpAddr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the unspecified IP address for the same IP version.
  pub fn unspecified_from(this: IpAddr) -> IpAddr { unimplemented!() }

}
