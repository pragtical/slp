// Use `import rand.musl` for musl support. The module provides `MuslRNG`.
module musl

  // Use `musl.seed_len` for the declared value `1`.
  pub const seed_len

  // block_size returns the number of bits that the RNG can produce in a single iteration.
  pub fn (s MuslRNG) block_size() int

  // free should be called when the generator is no longer needed.
  pub fn (s MuslRNG) free()

  // seed sets the current random state based on `seed_data`.
  // seed expects `seed_data` to be only one `u32`.
  pub fn (s MuslRNG) seed(seed_data []u32)

  // u16 returns a pseudorandom 16-bit unsigned integer (`u16`).
  pub fn (s MuslRNG) u16() u16

  // u32 returns a pseudorandom 32-bit unsigned integer (`u32`).
  pub fn (s MuslRNG) u32() u32

  // u64 returns a pseudorandom 64-bit unsigned integer (`u64`).
  pub fn (s MuslRNG) u64() u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned positive `u8`.
  pub fn (s MuslRNG) u8() u8

  // MuslRNG ported from https://git.musl-libc.org/cgit/musl/tree/src/prng/rand_r.c .
  pub struct MuslRNG {
  }
