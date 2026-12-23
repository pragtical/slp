// `uuid` generates and parses UUIDs (Universally Unique Identifiers) as defined in
module uuid

  // max_uuid is the Max UUID `ffffffff-ffff-ffff-ffff-ffffffffffff`, defined in
  // section 5.10 of RFC 9562.
  pub const max_uuid

  // nil_uuid is the Nil UUID `00000000-0000-0000-0000-000000000000`, defined in
  // section 5.9 of RFC 9562.
  pub const nil_uuid

  // compare returns -1 if `u` sorts before `v`, 1 if it sorts after `v`, and 0
  // if they are the same, in the big-endian byte order of section 6.11 of RFC 9562.
  pub fn (s UUID) compare(v UUID) int

  // str returns the lowercase hex-and-dash form of `u` defined in RFC 9562,
  // like `f81d4fae-7dec-11d0-a765-00a0c91e6bf6`.
  pub fn (s UUID) str() string

  // new returns a new UUID, generated with an algorithm suitable for most purposes.
  // At this time it is the same as `new_v4`.
  pub fn new() UUID

  // new_v4 returns a new version 4 UUID, which holds 122 random bits.
  pub fn new_v4() UUID

  // new_v7 returns a new version 7 UUID: the Unix time in milliseconds in its 48
  // most significant bits, then a 12-bit fraction of the millisecond and 62
  // random bits. The UUIDs it returns always sort in increasing order, except
  // when the system clock moves backwards.
  pub fn new_v7() UUID

  // parse returns the UUID represented by `s`, which can be in any of the forms
  // `f81d4fae-7dec-11d0-a765-00a0c91e6bf6`, `{f81d4fae-7dec-11d0-a765-00a0c91e6bf6}`,
  // `urn:uuid:f81d4fae-7dec-11d0-a765-00a0c91e6bf6` or `f81d4fae7dec11d0a76500a0c91e6bf6`.
  // The hexadecimal digits may be in any case.
  pub fn parse(s string) !UUID

  // UUID is a Universally Unique Identifier as specified in RFC 9562.
  // UUIDs can be compared with `==` and used as map keys.
  pub type UUID
