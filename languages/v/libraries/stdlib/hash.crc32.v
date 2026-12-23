// `sum_crc32q` and `sum_with_poly(crc32.crc32q, data)` calculate CRC-32Q, also called CRC-32/AIXM. This algorithm uses polynomial `0x814141ab`, zero initial state, zero final XOR, and non-reflected input and output. Its check value for `123456789` is `0x3010bf7f`.
module crc32
  // Castagnoli in `hash.crc32`, defined as `u32(0x82f63b78)`.
  pub const castagnoli

  // Named aliases for common CRC-32 variants.
  pub const crc32c
  // Crc32k in `hash.crc32`, defined as `koopman`.
  pub const crc32k
  // Crc32q in `hash.crc32`, defined as `q`.
  pub const crc32q
  // Crc32q reflected in `hash.crc32`, defined as `q_reflected`.
  pub const crc32q_reflected

  // polynomials
  pub const ieee
  // Koopman in `hash.crc32`, defined as `u32(0xeb31d82e)`.
  pub const koopman

  // q is the standard CRC-32Q polynomial (MSB-first).
  pub const q

  // q_reflected is the reflected (LSB-first) form of CRC-32Q polynomial.
  pub const q_reflected

  // checksum returns the CRC-32 checksum of data `b` by using the polynomial represented by `c`'s table.
  pub fn (s Crc32) checksum(b []u8) u32

  // update returns the updated CRC-32 checksum for `b`, starting from `crc`.
  // Use `crc = 0` for a fresh checksum, or pass a previous result to continue streaming.
  pub fn (s Crc32) update(crc u32, b []u8) u32

  // update_state updates an internal CRC state with the bytes in `b`.
  // Start from `~u32(0)` and finalize with `~state`.
  pub fn (s Crc32) update_state(state u32, b []u8) u32

  // new creates a `Crc32` polynomial.
  pub fn new(poly u32) &Crc32

  // sum calculates the CRC-32 checksum of `b` by using the IEEE polynomial.
  pub fn sum(b []u8) u32

  // sum_crc32c calculates the CRC-32C checksum of `b`.
  pub fn sum_crc32c(b []u8) u32

  // sum_crc32k calculates the CRC-32K checksum of `b`.
  pub fn sum_crc32k(b []u8) u32

  // sum_crc32q calculates the CRC-32Q (CRC-32/AIXM) checksum of `b`.
  // It uses non-reflected input/output, polynomial 0x814141ab, and zero init/xorout.
  pub fn sum_crc32q(b []u8) u32

  // sum_with_poly calculates the CRC-32 checksum of `b` for the provided polynomial.
  // Built-in constants use their canonical parameter sets.
  pub fn sum_with_poly(poly u32, b []u8) u32
