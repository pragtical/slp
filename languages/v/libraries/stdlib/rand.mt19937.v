// Use `import rand.mt19937` for mt19937 support. The module provides `MT19937RNG`.
module mt19937

  // Use `mt19937.seed_len` for the declared value `2`.
  pub const seed_len

  // block_size returns the number of bits that the RNG can produce in a single iteration.
  pub fn (s MT19937RNG) block_size() int

  // free should be called when the generator is no longer needed.
  pub fn (s MT19937RNG) free()

  // seed sets the current random state based on `seed_data`.
  // seed expects `seed_data` to be only two `u32`s in little-endian format as [lower, higher].
  pub fn (s MT19937RNG) seed(seed_data []u32)

  // u16 returns a pseudorandom 16bit int in range `[0, 2¹⁶)`.
  pub fn (s MT19937RNG) u16() u16

  // u32 returns a pseudorandom 32bit int in range `[0, 2³²)`.
  pub fn (s MT19937RNG) u32() u32

  // u64 returns a pseudorandom 64bit int in range `[0, 2⁶⁴)`.
  pub fn (s MT19937RNG) u64() u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned positive `u8`.
  pub fn (s MT19937RNG) u8() u8

  // MT19937RNG is generator that uses the Mersenne Twister algorithm with period 2^19937.
  // **NOTE**: The RNG is not seeded when instantiated so remember to seed it before use.
  pub struct MT19937RNG {
  }
