// Use `import rand.wyrand` for wyrand support. The module provides `WyRandRNG`.
module wyrand

  // Use `wyrand.seed_len` for the declared value `2`.
  pub const seed_len

  // block_size returns the number of bits that the RNG can produce in a single iteration.
  pub fn (s WyRandRNG) block_size() int

  // free should be called when the generator is no longer needed.
  // WyRandRNG contains no heap-allocated fields, so this is a no-op.
  pub fn (s WyRandRNG) free()

  // seed sets the seed, needs only two `u32`s in little-endian format as [lower, higher].
  pub fn (s WyRandRNG) seed(seed_data []u32)

  // u16 returns a pseudorandom 16bit int in range `[0, 2¹⁶)`.
  pub fn (s WyRandRNG) u16() u16

  // u32 returns a pseudorandom 32bit int in range `[0, 2³²)`.
  pub fn (s WyRandRNG) u32() u32

  // u64 returns a pseudorandom 64bit int in range `[0, 2⁶⁴)`.
  pub fn (s WyRandRNG) u64() u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned positive `u8`.
  pub fn (s WyRandRNG) u8() u8

  // WyRandRNG is a RNG based on the WyHash hashing algorithm.
  pub struct WyRandRNG {
  }
