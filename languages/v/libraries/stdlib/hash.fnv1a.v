// Use `import hash.fnv1a` for fnv1a support. The module provides `new_fnv1a64`, `sum32`, `sum32_bytes` and `sum32_string`.
module fnv1a

  // finish returns the current 64-bit digest without consuming state.
  pub fn (s Fnv1a64) finish() u64

  // sum returns the FNV-1a 64-bit digest of data in one shot.
  pub fn (s Fnv1a64) sum(data []u8) u64

  // write absorbs bytes into the hash state.
  pub fn (s Fnv1a64) write(p []u8) !

  // new_fnv1a64 creates an Fnv1a64 in its initial (offset-basis) state.
  pub fn new_fnv1a64() &Fnv1a64

  // sum32 returns a fnv1a hash of the memory block, described by the dynamic
  // byte array `data`.
  pub fn sum32(data []u8) u32

  // sum32_bytes returns a fnv1a hash of `data_len` bytes starting at
  // the address in the given &u8 pointer `data`.
  pub fn sum32_bytes(data &u8, data_len int) u32

  // sum32 returns a fnv1a hash of the string, described by `data`
  pub fn sum32_string(data string) u32

  // sum32_bytes returns a fnv1a hash of the struct `s`.
  pub fn sum32_struct(s &T) u32

  // sum64 returns a fnv1a hash of the memory block, described by the dynamic
  // byte array `data`.
  pub fn sum64(data []u8) u64

  // sum64_bytes returns a fnv1a hash of `data_len` bytes starting at
  // the address in the given &u8 pointer `data`.
  pub fn sum64_bytes(data &u8, data_len int) u64

  // sum64 returns a fnv1a hash of the string, described by `data`
  pub fn sum64_string(data string) u64

  // sum64_bytes returns a fnv1a hash of the struct `s`.
  pub fn sum64_struct(s &T) u64

  // Fnv1a64 is a streaming FNV-1a 64-bit hasher. It implements hash.Hasher:
  // bytes are absorbed with `write` and the digest is read any number of times
  // with `finish`.
  pub struct Fnv1a64 {
  }
