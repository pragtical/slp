// `maphash` provides a seeded 64-bit byte-stream hash for hash-table use. It is not cryptographically secure and does not guarantee resistance to deliberate collision attacks. Its API is inspired by Go's `hash/maphash`; hash values are not compatible with Go.
module maphash

  // reset resets the hasher to its initial state with the same seed.
  pub fn (s Hasher) reset()

  // sum64 returns the current 64-bit hash value without changing the state.
  // Hash values are not guaranteed to remain the same across library versions.
  pub fn (s Hasher) sum64() u64

  // write adds `data` to the hash.
  pub fn (s Hasher) write(data []u8)

  // write_string adds the raw bytes of s to the hash, including NUL and invalid UTF-8.
  pub fn (s Hasher) write_string(s string)

  // write_u64 adds the eight big-endian bytes of v to the hash.
  pub fn (s Hasher) write_u64(v u64)

  // make_seed returns a seed from the operating system's random source.
  // It does not use the global rand generator and may be called concurrently.
  // It panics if the operating system cannot provide random bytes.
  pub fn make_seed() Seed

  // new_hasher returns a Hasher initialized with seed, including the valid zero Seed{}.
  pub fn new_hasher(seed Seed) Hasher

  // Hasher is a hash function seeded with a Seed, suitable for use in hash
  // tables. It is not cryptographically secure.
  // A default Hasher uses the deterministic zero seed. Use new_hasher(make_seed())
  // for a randomized seed. A Hasher must not be mutated concurrently.
  pub struct Hasher {
  }

  // Seed is an opaque seed value used to initialize a Hasher.
  pub struct Seed {
  }
