// Use `import rand.pcg32` for pcg32 support. The module provides `PCG32RNG`.
module pcg32

  // Use `pcg32.seed_len` for the declared value `4`.
  pub const seed_len

  // block_size returns the number of bits that the RNG can produce in a single iteration.
  pub fn (s PCG32RNG) block_size() int

  // free should be called when the generator is no longer needed.
  pub fn (s PCG32RNG) free()

  // seed seeds the PCG32RNG with 4 `u32` values.
  // The first 2 represent the 64-bit initial state as `[lower 32 bits, higher 32 bits]`
  // The last 2 represent the 64-bit stream/step of the PRNG.
  pub fn (s PCG32RNG) seed(seed_data []u32)

  // u16 returns a pseudorandom 16-bit unsigned integer (`u16`).
  pub fn (s PCG32RNG) u16() u16

  // u32 returns a pseudorandom unsigned `u32`.
  pub fn (s PCG32RNG) u32() u32

  // u64 returns a pseudorandom 64-bit unsigned `u64`.
  pub fn (s PCG32RNG) u64() u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned positive `u8`.
  pub fn (s PCG32RNG) u8() u8

  // PCG32RNG is ported from http://www.pcg-random.org/download.html .
  // https://github.com/imneme/pcg-c-basic/blob/master/pcg_basic.c, and
  // https://github.com/imneme/pcg-c-basic/blob/master/pcg_basic.h
  pub struct PCG32RNG {
  }
