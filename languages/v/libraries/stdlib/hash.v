// On the C backends, `wyhash64_c` mixes both halves of each input's 128-bit product, including on C compilers without a 128-bit integer type. Each input is mixed independently, so matching a hash seed in one half of a 128-bit map key preserves the other half's contribution. Upper key bits affect the low hash bits used by maps. Hash values may change between compiler versions and should not be persisted.
module hash

  // sum64 returns a hash given a byte array `key` and a `seed`.
  pub fn sum64(key []u8, seed u64) u64

  // sum64_string returns a hash given a V string `key` and a `seed`.
  pub fn sum64_string(key string, seed u64) u64

  // wyhash64_c returns a hash given two u64 values `a` and `b`.
  pub fn wyhash64_c(a u64, b u64) u64

  // wyhash_c returns a hash given a byte string `key`, its `len`, and a `seed`.
  // The key is only read, never modified.
  pub fn wyhash_c(key &u8, len u64, seed u64) u64

  // wymum returns a hash by performing multiply and mix on `a` and `b`.
  pub fn wymum(a u64, b u64) u64
  // Implement this contract for hash operations.
  pub interface Hash

  // Hasher is the interface for streaming 64-bit hashers: bytes are fed with
  // `write` and the digest is read with `finish`, which must be repeatable
  // without consuming state. It is the V-idiomatic equivalent of Rust's
  // `std::hash::Hasher`, for use in generic hashed containers.
  // See fnv1a.Fnv1a64 for a conforming implementation.
  pub interface Hasher
