// Use `import rand.xoroshiro128pp` for xoroshiro128pp support. The module provides `XOROS128PPRNG`.
module xoroshiro128pp

  // u32, that is
  pub const seed_len

  // block_size returns the number of bits that the RNG can produce in a single iteration.
  pub fn (s XOROS128PPRNG) block_size() int

  // free should be called when the generator is no longer needed.
  pub fn (s XOROS128PPRNG) free()

  // seed seeds the XOROS128PPRNG with 4 `u32` values.
  pub fn (s XOROS128PPRNG) seed(seed_data []u32)

  // u16 returns a pseudorandom 16-bit unsigned integer (`u16`).
  pub fn (s XOROS128PPRNG) u16() u16

  // u32 returns a pseudorandom unsigned `u32`.
  pub fn (s XOROS128PPRNG) u32() u32

  // u64 returns a pseudorandom 64-bit unsigned `u64`.
  pub fn (s XOROS128PPRNG) u64() u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned `u8`.
  pub fn (s XOROS128PPRNG) u8() u8

  // XOROS128PPRNG is ported from https://prng.di.unimi.it/xoroshiro128plusplus.c .
  pub struct XOROS128PPRNG {
  }
