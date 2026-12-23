// Use `import hash.crc64` for crc64 support. The module provides `new`, `sum` and `sum_with_poly`.
module crc64

  // Polynomial constants for CRC-64
  pub const ecma

  // checksum returns the CRC-64 checksum of data `b` by using the polynomial represented by `c`'s table.
  pub fn (s Crc64) checksum(b []u8) u64

  // update returns the updated CRC-64 checksum for `b`, starting from `crc`.
  // Use `crc = 0` for a fresh checksum, or pass a previous result to continue streaming.
  pub fn (s Crc64) update(crc u64, b []u8) u64

  // update_state updates an internal CRC state with the bytes in `b`.
  // For CRC-64-ECMA-182, use state 0 for a new stream.
  pub fn (s Crc64) update_state(state u64, b []u8) u64

  // new creates a `Crc64` polynomial.
  pub fn new(poly u64) &Crc64

  // sum calculates the CRC-64 checksum of `b` by using the ECMA polynomial.
  pub fn sum(b []u8) u64

  // sum_with_poly calculates the CRC-64 checksum of `b` for the provided polynomial.
  pub fn sum_with_poly(poly u64, b []u8) u64
