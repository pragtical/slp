use net::ip;

// Import `net::ip` to use these exported functions.
export namespace ip {

  // Use `ip::to_native(a: addr, port: u16)` after importing `net::ip`. The result has type `sys::sockaddr`.
  export fn to_native(a: addr, port: u16) sys::sockaddr;

  // Use `ip::from_native(a: sys::sockaddr)` after importing `net::ip`. The result has type `(addr, u16)`.
  export fn from_native(a: sys::sockaddr) (addr, u16);

  // Use `ip::native_addrlen(a: addr)` after importing `net::ip`. The result has type `u32`.
  export fn native_addrlen(a: addr) u32;

  // Test if two `addr`s are equal.
  export fn equal(l: addr, r: addr) bool;

  // Parses an IPv4 address.
  export fn parsev4(st: str) (addr4 | invalid);

  // Parses an IPv6 address.
  export fn parsev6(st: str) (addr6 | invalid);

  // Parses an IP address.
  export fn parse(s: str) (addr | invalid);

  // Parse an IP subnet in CIDR notation e.g. 192.168.1.0/24
  export fn parsecidr(st: str) (subnet | invalid);

  // Formats an `addr` or `subnet` and prints it to a stream.
  export fn fmt(s: io::handle, item: (...addr | subnet)) (size | io::error);

  // Formats an `addr` or `subnet` as a string. The return value is statically
  // allocated and will be overwritten on subsequent calls; see `strings::dup` to
  // extend its lifetime.
  export fn string(item: (...addr | subnet)) str;

  // Returns whether an `addr` (or another `subnet`) is contained
  // within a `subnet`.
  export fn subnet_contains(sub: subnet, item: (addr | subnet)) bool;

}
