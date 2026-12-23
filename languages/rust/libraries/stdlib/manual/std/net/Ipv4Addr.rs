use std::net::Ipv4Addr;

/// An IPv4 address.
impl Ipv4Addr {

  /// Returns the four eight-bit integers that make up this address as a slice.
  pub fn as_octets(&self) -> &[u8 { unimplemented!() }

  /// Use `std::net::Ipv4Addr::backward(start: Self, count: usize)` to obtain `Self`.
  pub fn backward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `std::net::Ipv4Addr::backward_checked(start: Ipv4Addr, count: usize)` to obtain `Option<Ipv4Addr>`.
  pub fn backward_checked(start: Ipv4Addr, count: usize) -> Option<Ipv4Addr> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::backward_overflowing(start: Ipv4Addr, count: usize)` to obtain `(Ipv4Addr, bool)`.
  pub fn backward_overflowing(start: Ipv4Addr, count: usize) -> (Ipv4Addr, bool) { unimplemented!() }

  /// Use `std::net::Ipv4Addr::backward_unchecked(start: Ipv4Addr, count: usize)` to obtain `Ipv4Addr`.
  pub fn backward_unchecked(start: Ipv4Addr, count: usize) -> Ipv4Addr { unimplemented!() }

  /// Use `std::net::Ipv4Addr::bitand(self, rhs: Ipv4Addr)` to obtain `Ipv4Addr`.
  pub fn bitand(self, rhs: Ipv4Addr) -> Ipv4Addr { unimplemented!() }

  /// Use `std::net::Ipv4Addr::bitand_assign(&mut self, rhs: Ipv4Addr)` to obtain `()`.
  pub fn bitand_assign(&mut self, rhs: Ipv4Addr) -> () { unimplemented!() }

  /// Use `std::net::Ipv4Addr::bitor(self, rhs: Ipv4Addr)` to obtain `Ipv4Addr`.
  pub fn bitor(self, rhs: Ipv4Addr) -> Ipv4Addr { unimplemented!() }

  /// Use `std::net::Ipv4Addr::bitor_assign(&mut self, rhs: Ipv4Addr)` to obtain `()`.
  pub fn bitor_assign(&mut self, rhs: Ipv4Addr) -> () { unimplemented!() }

  /// Use `std::net::Ipv4Addr::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::Ipv4Addr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::Ipv4Addr::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::Ipv4Addr::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::net::Ipv4Addr::clone(&self)` to obtain `Ipv4Addr`.
  pub fn clone(&self) -> Ipv4Addr { unimplemented!() }

  /// Use `std::net::Ipv4Addr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::net::Ipv4Addr::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::net::Ipv4Addr::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::net::Ipv4Addr::cmp(&self, other: &Ipv4Addr)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Ipv4Addr) -> Ordering { unimplemented!() }

  /// Use `std::net::Ipv4Addr::eq(&self, other: &Ipv4Addr)` to obtain `bool`.
  pub fn eq(&self, other: &Ipv4Addr) -> bool { unimplemented!() }

  /// Use `std::net::Ipv4Addr::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::forward(start: Self, count: usize)` to obtain `Self`.
  pub fn forward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `std::net::Ipv4Addr::forward_checked(start: Ipv4Addr, count: usize)` to obtain `Option<Ipv4Addr>`.
  pub fn forward_checked(start: Ipv4Addr, count: usize) -> Option<Ipv4Addr> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::forward_overflowing(start: Ipv4Addr, count: usize)` to obtain `(Ipv4Addr, bool)`.
  pub fn forward_overflowing(start: Ipv4Addr, count: usize) -> (Ipv4Addr, bool) { unimplemented!() }

  /// Use `std::net::Ipv4Addr::forward_unchecked(start: Ipv4Addr, count: usize)` to obtain `Ipv4Addr`.
  pub fn forward_unchecked(start: Ipv4Addr, count: usize) -> Ipv4Addr { unimplemented!() }

  /// Copies this address to a new IpAddr::V4.
  pub fn from(ipv4: Ipv4Addr) -> IpAddr { unimplemented!() }

  /// Converts a native byte order u32 into an IPv4 address.
  pub fn from_bits(bits: u32) -> Ipv4Addr { unimplemented!() }

  /// Creates an Ipv4Addr from a four element byte array.
  pub fn from_octets(octets: [u8; 4]) -> Ipv4Addr { unimplemented!() }

  /// Use `std::net::Ipv4Addr::from_str(s: &str)` to obtain `Result<Ipv4Addr, AddrParseError>`.
  pub fn from_str(s: &str) -> Result<Ipv4Addr, AddrParseError> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv4Addr::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv4Addr::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::net::Ipv4Addr::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if this address part of the 198.18.0.0/15 range, which is reserved for network devices benchmarking.
  pub fn is_benchmarking(&self) -> bool { unimplemented!() }

  /// Returns true if this is a broadcast address (255.255.255.255).
  pub fn is_broadcast(&self) -> bool { unimplemented!() }

  /// Returns true if this address is in a range designated for documentation.
  pub fn is_documentation(&self) -> bool { unimplemented!() }

  /// Use `std::net::Ipv4Addr::is_global(&self)` to obtain `bool`.
  pub fn is_global(&self) -> bool { unimplemented!() }

  /// Returns true if the address is link-local (169.254.0.0/16).
  pub fn is_link_local(&self) -> bool { unimplemented!() }

  /// Returns true if this is a loopback address (127.0.0.0/8).
  pub fn is_loopback(&self) -> bool { unimplemented!() }

  /// Returns true if this is a multicast address (224.0.0.0/4).
  pub fn is_multicast(&self) -> bool { unimplemented!() }

  /// Returns true if this is a private address.
  pub fn is_private(&self) -> bool { unimplemented!() }

  /// Returns true if this address is reserved by IANA for future use.
  pub fn is_reserved(&self) -> bool { unimplemented!() }

  /// Returns true if this address is part of the Shared Address Space defined in IETF RFC 6598 (100.64.0.0/10).
  pub fn is_shared(&self) -> bool { unimplemented!() }

  /// Returns true for the special ‘unspecified’ address (0.0.0.0).
  pub fn is_unspecified(&self) -> bool { unimplemented!() }

  /// Use `std::net::Ipv4Addr::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv4Addr::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv4Addr::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::Ipv4Addr::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::Ipv4Addr::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new IPv4 address from four eight-bit octets.
  pub fn new(a: u8, b: u8, c: u8, d: u8) -> Ipv4Addr { unimplemented!() }

  /// Use `std::net::Ipv4Addr::not(self)` to obtain `Ipv4Addr`.
  pub fn not(self) -> Ipv4Addr { unimplemented!() }

  /// Returns the four eight-bit integers that make up this address.
  pub fn octets(&self) -> [u8 { unimplemented!() }

  /// Parse an IPv4 address from a slice of bytes.
  pub fn parse_ascii(b: &[u8]) -> Result<Ipv4Addr, AddrParseError> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::partial_cmp(&self, other: &Ipv4Addr)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Ipv4Addr) -> Option<Ordering> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::steps_between(_: &Ipv4Addr, _: &Ipv4Addr)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(_: &Ipv4Addr, _: &Ipv4Addr) -> (usize, Option<usize>) { unimplemented!() }

  /// Converts an IPv4 address into a u32 representation using native byte order.
  pub fn to_bits(self) -> u32 { unimplemented!() }

  /// Converts this address to an IPv4-compatible IPv6 address.
  pub fn to_ipv6_compatible(&self) -> Ipv6Addr { unimplemented!() }

  /// Converts this address to an IPv4-mapped IPv6 address.
  pub fn to_ipv6_mapped(&self) -> Ipv6Addr { unimplemented!() }

  /// Use `std::net::Ipv4Addr::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::net::Ipv4Addr::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::net::Ipv4Addr::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::net::Ipv4Addr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
