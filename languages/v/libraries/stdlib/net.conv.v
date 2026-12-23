// `net.conv` provides a convenient way to convert number values *to*, and *from* the network byte order format (which is always big endian).
module conv

  // hton16 converts the 16 bit value `host` to the net format (htons)
  pub fn hton16(host u16) u16

  // hton32 converts the 32 bit value `host` to the net format (htonl)
  pub fn hton32(host u32) u32

  // hton64 converts the 64 bit value `host` to the net format (htonll)
  pub fn hton64(host u64) u64

  // htonf32 converts the 32 bit double `host` to the net format
  pub fn htonf32(host f32) f32

  // htonf64 converts the 64 bit double `host` to the net format
  pub fn htonf64(host f64) f64

  // ntoh16 converts the 16 bit value `net` to the host format (ntohs)
  pub fn ntoh16(net u16) u16

  // ntoh32 converts the 32 bit value `net` to the host format (ntohl)
  pub fn ntoh32(net u32) u32

  // ntoh64 converts the 64 bit value `net` to the host format (ntohll)
  pub fn ntoh64(net u64) u64

  // reverse_bytes_u16 reverse a u16's byte order
  pub fn reverse_bytes_u16(a u16) u16

  // reverse_bytes_u32 reverse a u32's byte order
  pub fn reverse_bytes_u32(a u32) u32

  // reverse_bytes_u64 reverse a u64's byte order
  pub fn reverse_bytes_u64(a u64) u64

  // u64tovarint converts the given 64 bit number `n`, where n < 2^62 to a byte array,
  // using the variable length unsigned integer encoding from:
  // https://datatracker.ietf.org/doc/html/rfc9000#section-16 .
  // The returned array length .len, will be in [1,2,4,8] .
  pub fn u64tovarint(n u64) ![]u8

  // varinttou64 parses a variable length number from the start of the
  // given byte array `b`. If it succeeds, it returns the decoded number,
  // and the length of the parsed byte span.
  pub fn varinttou64(b []u8) !(u64, u8)
