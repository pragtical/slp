"""
A fast, lightweight IPv4/IPv6 manipulation library in Python.
"""

IPV4LENGTH: int
"""
Declared as `IPV4LENGTH = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

IPV6LENGTH: int
"""
Declared as `IPV6LENGTH = 128`. Use the symbolic name because values can differ between platforms or releases.
"""

def ip_address(address: _RawIPAddress) -> IPv4Address | IPv6Address:
  """
  Take an IP string/int and return an object of the correct type.
  """
  ...

def ip_network(address: _RawIPAddress | _RawNetworkPart | tuple[_RawIPAddress] | tuple[_RawIPAddress, int], strict: bool=True) -> IPv4Network | IPv6Network:
  """
  Take an IP string/int and return an object of the correct type.
  """
  ...

def ip_interface(address: _RawIPAddress | _RawNetworkPart | tuple[_RawIPAddress] | tuple[_RawIPAddress, int]) -> IPv4Interface | IPv6Interface:
  """
  Take an IP string/int and return an object of the correct type.
  """
  ...

class IPv4Address:
  """
  Construct an IPv4 address.  An `AddressValueError` is raised if *address* is not a valid IPv4 address.
  """

  is_global: bool
  """
  Is global exposed by `IPv4Address`. Read it from the instance as `obj.is_global`.
  """

  is_link_local: bool
  """
  `True` if the address is reserved for link-local usage.  See
  """

  is_loopback: bool
  """
  `True` if this is a loopback address.  See `3330` (for IPv4) or `2373` (for IPv6).
  """

  is_multicast: bool
  """
  `True` if the address is reserved for multicast use.  See
  """

  is_private: bool
  """
  Is private exposed by `IPv4Address`. Read it from the instance as `obj.is_private`.
  """

  is_reserved: bool
  """
  True` if the address is noted as reserved by the IETF. For IPv4, this is only `240.0.0.0/4`, the `Reserved` address block. For IPv6, this is all addresses `allocated _ as `Reserved by IETF` for future use.
  """

  is_unspecified: bool
  """
  `True` if the address is unspecified.  See `5735` (for IPv4) or `2373` (for IPv6).
  """

  packed: bytes
  """
  The binary representation of this address - a `bytes` object of the appropriate length (most significant octet first). This is 4 bytes for IPv4 and 16 bytes for IPv6.
  """

  ipv6_mapped: IPv6Address
  """
  Return the IPv4-mapped IPv6 address.
  """

  version: int
  """
  Declared as `version = 4`.
  """

  max_prefixlen: int
  """
  Declared as `max_prefixlen = 32`.
  """

  version: Literal[4]
  """
  The appropriate version number: `4` for IPv4, `6` for IPv6.
  """

  max_prefixlen: Literal[32]
  """
  The total number of bits in the address representation for this version: `32` for IPv4, `128` for IPv6.
  """

class IPv4Network:
  """
  Use `ipaddress.IPv4Network` in annotations or in `isinstance(value, ipaddress.IPv4Network)` for runtime classes.
  """

  version: int
  """
  Declared as `version = 4`.
  """

  max_prefixlen: int
  """
  Declared as `max_prefixlen = 32`.
  """

  version: Literal[4]
  """
  Declared as `version = 4`.
  """

  max_prefixlen: Literal[32]
  """
  Refer to the corresponding attribute documentation in
  """

class IPv4Interface(IPv4Address):
  """
  Construct an IPv4 interface.  The meaning of *address* is as in the constructor of `IPv4Network`, except that arbitrary host addresses are always accepted.
  """

  netmask: IPv4Address
  """
  Read `value.netmask` on a `IPv4Interface` instance. The annotated type is `IPv4Address`.
  """

  network: IPv4Network
  """
  The network (`IPv4Network`) this interface belongs to.
  """

  hostmask: IPv4Address
  """
  Returns `self.network.hostmask`.
  """

  ip: IPv4Address
  """
  The address (`IPv4Address`) without network information.
  """

  with_hostmask: str
  """
  A string representation of the interface with the network as a host mask.
  """

  with_netmask: str
  """
  A string representation of the interface with the network as a net mask.
  """

  with_prefixlen: str
  """
  A string representation of the interface with the mask in prefix notation.
  """

class IPv6Address:
  """
  Construct an IPv6 address.  An `AddressValueError` is raised if *address* is not a valid IPv6 address.
  """

  is_global: bool
  """
  Is global exposed by `IPv6Address`. Read it from the instance as `obj.is_global`.
  """

  is_link_local: bool
  """
  Test if the address is reserved for link-local.
  """

  is_loopback: bool
  """
  Test if the address is a loopback address.
  """

  is_multicast: bool
  """
  Test if the address is reserved for multicast use.
  """

  is_private: bool
  """
  Is private exposed by `IPv6Address`. Read it from the instance as `obj.is_private`.
  """

  is_reserved: bool
  """
  Test if the address is otherwise IETF reserved.
  """

  is_unspecified: bool
  """
  Test if the address is unspecified.
  """

  packed: bytes
  """
  The binary representation of this address.
  """

  ipv4_mapped: IPv4Address | None
  """
  For addresses that appear to be IPv4 mapped addresses in the range `::FFFF:0:0/96` as defined by `4291`, this property reports the embedded IPv4 address. For any other address, this property will be `None`.
  """

  is_site_local: bool
  """
  `True` if the address is reserved for site-local usage.  Note that the site-local address space has been deprecated by `3879`. Use
  """

  sixtofour: IPv4Address | None
  """
  For addresses that appear to be 6to4 addresses  (starting with `2002::/16`) as defined by `3056`, this property will report the embedded IPv4 address.  For any other address, this property will be `None`.
  """

  teredo: tuple[IPv4Address, IPv4Address] | None
  """
  For addresses that appear to be Teredo addresses (starting with `2001::/32`) as defined by `4380`, this property will report the embedded `(server, client)` IP address pair.  For any other address, this property will be `None`.
  """

  scope_id: str | None
  """
  For scoped addresses as defined by `4007`, this property identifies the particular zone of the address's scope that the address belongs to, as a string. When no scope zone is specified, this property will be `None`.
  """

  version: int
  """
  Declared as `version = 6`.
  """

  max_prefixlen: int
  """
  Declared as `max_prefixlen = 128`.
  """

  version: Literal[6]
  """
  Declared as `version = 6`.
  """

  max_prefixlen: Literal[128]
  """
  Declared as `max_prefixlen = 128`.
  """

class IPv6Network:
  """
  Use `ipaddress.IPv6Network` in annotations or in `isinstance(value, ipaddress.IPv6Network)` for runtime classes.
  """

  is_site_local: bool
  """
  This attribute is true for the network as a whole if it is true for both the network address and the broadcast address.
  """

  version: int
  """
  Declared as `version = 6`.
  """

  max_prefixlen: int
  """
  Declared as `max_prefixlen = 128`.
  """

  version: Literal[6]
  """
  Declared as `version = 6`.
  """

  max_prefixlen: Literal[128]
  """
  Declared as `max_prefixlen = 128`.
  """

class IPv6Interface(IPv6Address):
  """
  Construct an IPv6 interface.  The meaning of *address* is as in the constructor of `IPv6Network`, except that arbitrary host addresses are always accepted.
  """

  netmask: IPv6Address
  """
  Read `value.netmask` on a `IPv6Interface` instance. The annotated type is `IPv6Address`.
  """

  network: IPv6Network
  """
  Read `value.network` on a `IPv6Interface` instance. The annotated type is `IPv6Network`.
  """

  hostmask: IPv6Address
  """
  Returns `self.network.hostmask`.
  """

  ip: IPv6Address
  """
  Returns `IPv6Address(self._ip)`.
  """

  with_hostmask: str
  """
  Refer to the corresponding attribute documentation in
  """

  with_netmask: str
  """
  Returns `'%s/%s' % (self._string_from_ip_int(self._ip), self.netmask)`.
  """

  with_prefixlen: str
  """
  Returns `'%s/%s' % (self._string_from_ip_int(self._ip), self._prefixlen)`.
  """

def v4_int_to_packed(address: int) -> bytes:
  """
  Represent an address as 4 packed bytes in network (big-endian) order.
  """
  ...

def v6_int_to_packed(address: int) -> bytes:
  """
  Represent an address as 16 packed bytes in network (big-endian) order.
  """
  ...

def summarize_address_range(first: IPv4Address, last: IPv4Address) -> Iterator[IPv4Network]:
  """
  Summarize a network range given the first and last IP addresses.
  """
  ...

def summarize_address_range(first: IPv6Address, last: IPv6Address) -> Iterator[IPv6Network]:
  """
  Summarize a network range given the first and last IP addresses.
  """
  ...

def summarize_address_range(first: IPv4Address | IPv6Address, last: IPv4Address | IPv6Address) -> Iterator[IPv4Network] | Iterator[IPv6Network]:
  """
  Summarize a network range given the first and last IP addresses.
  """
  ...

def collapse_addresses(addresses: Iterable[_N]) -> Iterator[_N]:
  """
  Collapse a list of IP objects.
  """
  ...

def get_mixed_type_key(obj: _A) -> tuple[int, _A]:
  """
  Return a key suitable for sorting between networks and addresses.
  """
  ...

def get_mixed_type_key(obj: IPv4Network) -> tuple[int, IPv4Address, IPv4Address]:
  """
  Return a key suitable for sorting between networks and addresses.
  """
  ...

def get_mixed_type_key(obj: IPv6Network) -> tuple[int, IPv6Address, IPv6Address]:
  """
  Return a key suitable for sorting between networks and addresses.
  """
  ...

class AddressValueError(ValueError):
  """
  A Value Error related to the address.
  """

class NetmaskValueError(ValueError):
  """
  A Value Error related to the netmask.
  """
