use std::net::Ipv6Addr;

/// An IPv6 address.
impl Ipv6Addr {

  /// Returns the sixteen eight-bit integers the IPv6 address consists of as a slice.
  pub fn as_octets(&self) -> &[u8 { unimplemented!() }

  /// Use `std::net::Ipv6Addr::backward(start: Self, count: usize)` to obtain `Self`.
  pub fn backward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `std::net::Ipv6Addr::backward_checked(start: Ipv6Addr, count: usize)` to obtain `Option<Ipv6Addr>`.
  pub fn backward_checked(start: Ipv6Addr, count: usize) -> Option<Ipv6Addr> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::backward_overflowing(start: Ipv6Addr, count: usize)` to obtain `(Ipv6Addr, bool)`.
  pub fn backward_overflowing(start: Ipv6Addr, count: usize) -> (Ipv6Addr, bool) { unimplemented!() }

  /// Use `std::net::Ipv6Addr::backward_unchecked(start: Ipv6Addr, count: usize)` to obtain `Ipv6Addr`.
  pub fn backward_unchecked(start: Ipv6Addr, count: usize) -> Ipv6Addr { unimplemented!() }

  /// Use `std::net::Ipv6Addr::bitand(self, rhs: Ipv6Addr)` to obtain `Ipv6Addr`.
  pub fn bitand(self, rhs: Ipv6Addr) -> Ipv6Addr { unimplemented!() }

  /// Use `std::net::Ipv6Addr::bitand_assign(&mut self, rhs: Ipv6Addr)` to obtain `()`.
  pub fn bitand_assign(&mut self, rhs: Ipv6Addr) -> () { unimplemented!() }

  /// Use `std::net::Ipv6Addr::bitor(self, rhs: Ipv6Addr)` to obtain `Ipv6Addr`.
  pub fn bitor(self, rhs: Ipv6Addr) -> Ipv6Addr { unimplemented!() }

  /// Use `std::net::Ipv6Addr::bitor_assign(&mut self, rhs: Ipv6Addr)` to obtain `()`.
  pub fn bitor_assign(&mut self, rhs: Ipv6Addr) -> () { unimplemented!() }

  /// Use `std::net::Ipv6Addr::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::net::Ipv6Addr::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::net::Ipv6Addr::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::Ipv6Addr::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::net::Ipv6Addr::clone(&self)` to obtain `Ipv6Addr`.
  pub fn clone(&self) -> Ipv6Addr { unimplemented!() }

  /// Use `std::net::Ipv6Addr::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::net::Ipv6Addr::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::net::Ipv6Addr::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::net::Ipv6Addr::cmp(&self, other: &Ipv6Addr)` to obtain `Ordering`.
  pub fn cmp(&self, other: &Ipv6Addr) -> Ordering { unimplemented!() }

  /// Use `std::net::Ipv6Addr::eq(&self, other: &Ipv6Addr)` to obtain `bool`.
  pub fn eq(&self, other: &Ipv6Addr) -> bool { unimplemented!() }

  /// Use `std::net::Ipv6Addr::fmt(&self, fmt: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, fmt: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::forward(start: Self, count: usize)` to obtain `Self`.
  pub fn forward(start: Self, count: usize) -> Self { unimplemented!() }

  /// Use `std::net::Ipv6Addr::forward_checked(start: Ipv6Addr, count: usize)` to obtain `Option<Ipv6Addr>`.
  pub fn forward_checked(start: Ipv6Addr, count: usize) -> Option<Ipv6Addr> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::forward_overflowing(start: Ipv6Addr, count: usize)` to obtain `(Ipv6Addr, bool)`.
  pub fn forward_overflowing(start: Ipv6Addr, count: usize) -> (Ipv6Addr, bool) { unimplemented!() }

  /// Use `std::net::Ipv6Addr::forward_unchecked(start: Ipv6Addr, count: usize)` to obtain `Ipv6Addr`.
  pub fn forward_unchecked(start: Ipv6Addr, count: usize) -> Ipv6Addr { unimplemented!() }

  /// Copies this address to a new IpAddr::V6.
  pub fn from(ipv6: Ipv6Addr) -> IpAddr { unimplemented!() }

  /// Converts a native byte order u128 into an IPv6 address.
  pub fn from_bits(bits: u128) -> Ipv6Addr { unimplemented!() }

  /// Creates an Ipv6Addr from a sixteen element byte array.
  pub fn from_octets(octets: [u8; 16]) -> Ipv6Addr { unimplemented!() }

  /// Creates an Ipv6Addr from an eight element 16-bit array.
  pub fn from_segments(segments: [u16; 8]) -> Ipv6Addr { unimplemented!() }

  /// Use `std::net::Ipv6Addr::from_str(s: &str)` to obtain `Result<Ipv6Addr, AddrParseError>`.
  pub fn from_str(s: &str) -> Result<Ipv6Addr, AddrParseError> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv6Addr::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv6Addr::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::net::Ipv6Addr::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if this is an address reserved for benchmarking (2001:2::/48).
  pub fn is_benchmarking(&self) -> bool { unimplemented!() }

  /// Returns true if this is an address reserved for documentation (2001:db8::/32 and 3fff::/20).
  pub fn is_documentation(&self) -> bool { unimplemented!() }

  /// Returns true if the address appears to be globally reachable as specified by the IANA IPv6 Special-Purpose Address Registry.
  pub fn is_global(&self) -> bool { unimplemented!() }

  /// Returns true if the address is an IPv4-mapped address (::ffff:0:0/96).
  pub fn is_ipv4_mapped(&self) -> bool { unimplemented!() }

  /// Returns true if this is the loopback address (::1), as defined in IETF RFC 4291 section 2.5.3.
  pub fn is_loopback(&self) -> bool { unimplemented!() }

  /// Returns true if this is a multicast address (ff00::/8).
  pub fn is_multicast(&self) -> bool { unimplemented!() }

  /// Returns true if this is a unicast address, as defined by IETF RFC 4291. Any address that is not a multicast address (ff00::/8) is unicast.
  pub fn is_unicast(&self) -> bool { unimplemented!() }

  /// Returns true if the address is a globally routable unicast address.
  pub fn is_unicast_global(&self) -> bool { unimplemented!() }

  /// Returns true if the address is a unicast address with link-local scope, as defined in RFC 4291.
  pub fn is_unicast_link_local(&self) -> bool { unimplemented!() }

  /// Returns true if this is a unique local address (fc00::/7).
  pub fn is_unique_local(&self) -> bool { unimplemented!() }

  /// Returns true for the special ‘unspecified’ address (::).
  pub fn is_unspecified(&self) -> bool { unimplemented!() }

  /// Use `std::net::Ipv6Addr::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv6Addr::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::net::Ipv6Addr::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::net::Ipv6Addr::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Returns the address’s multicast scope if the address is multicast.
  pub fn multicast_scope(&self) -> Option<Ipv6MulticastScope> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Creates a new IPv6 address from eight 16-bit segments.
  pub fn new( a: u16, b: u16, c: u16, d: u16, e: u16, f: u16, g: u16, h: u16, ) -> Ipv6Addr { unimplemented!() }

  /// Use `std::net::Ipv6Addr::not(self)` to obtain `Ipv6Addr`.
  pub fn not(self) -> Ipv6Addr { unimplemented!() }

  /// Returns the sixteen eight-bit integers the IPv6 address consists of.
  pub fn octets(&self) -> [u8 { unimplemented!() }

  /// Parse an IPv6 address from a slice of bytes.
  pub fn parse_ascii(b: &[u8]) -> Result<Ipv6Addr, AddrParseError> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::partial_cmp(&self, other: &Ipv6Addr)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &Ipv6Addr) -> Option<Ordering> { unimplemented!() }

  /// Returns the eight 16-bit segments that make up this address.
  pub fn segments(&self) -> [u16 { unimplemented!() }

  /// Use `std::net::Ipv6Addr::steps_between(_: &Ipv6Addr, _: &Ipv6Addr)` to obtain `(usize, Option<usize>)`.
  pub fn steps_between(_: &Ipv6Addr, _: &Ipv6Addr) -> (usize, Option<usize>) { unimplemented!() }

  /// Converts an IPv6 address into a u128 representation using native byte order.
  pub fn to_bits(self) -> u128 { unimplemented!() }

  /// Converts this address to an IpAddr::V4 if it is an IPv4-mapped address, otherwise returns self wrapped in an IpAddr::V6.
  pub fn to_canonical(&self) -> IpAddr { unimplemented!() }

  /// Converts this address to an IPv4 address if it is either an IPv4-compatible address as defined in IETF RFC 4291 section 2.5.5.1, or an IPv4-mapped address as defined in IETF RFC 4291 section 2.5.5.2, otherwise returns None.
  pub fn to_ipv4(&self) -> Option<Ipv4Addr> { unimplemented!() }

  /// Converts this address to an IPv4 address if it’s an IPv4-mapped address, as defined in IETF RFC 4291 section 2.5.5.2, otherwise returns None.
  pub fn to_ipv4_mapped(&self) -> Option<Ipv4Addr> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Use `std::net::Ipv6Addr::to_string(&self)` to obtain `String`.
  pub fn to_string(&self) -> String { unimplemented!() }

  /// Use `std::net::Ipv6Addr::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::net::Ipv6Addr::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

}
