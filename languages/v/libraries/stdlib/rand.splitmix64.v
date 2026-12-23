// Use `import rand.splitmix64` for splitmix64 support. The module provides `SplitMix64RNG`.
module splitmix64

  // Use `splitmix64.seed_len` for the declared value `2`.
  pub const seed_len

  // block_size returns the number of bits that the RNG can produce in a single iteration.
  pub fn (s SplitMix64RNG) block_size() int

  // free should be called when the generator is no longer needed.
  pub fn (s SplitMix64RNG) free()

  // seed sets the seed of the accepting SplitMix64RNG to the given data in little-endian format (i.e. lower 32 bits are in [0] and higher 32 bits in [1]).
  pub fn (s SplitMix64RNG) seed(seed_data []u32)

  // u16 returns a pseudorandom 16bit int in range `[0, 2¹⁶)`.
  pub fn (s SplitMix64RNG) u16() u16

  // u32 returns a pseudorandom 32bit int in range `[0, 2³²)`.
  pub fn (s SplitMix64RNG) u32() u32

  // u64 returns a pseudorandom 64bit int in range `[0, 2⁶⁴)`.
  pub fn (s SplitMix64RNG) u64() u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned positive `u8`.
  pub fn (s SplitMix64RNG) u8() u8

  // SplitMix64RNG is ported from http://xoshiro.di.unimi.it/splitmix64.c .
  pub struct SplitMix64RNG {
  }
