// Use `import rand.sys` for sys support. The module provides `SysRNG`.
module sys

  // Use `sys.seed_len` for the declared value `1`.
  pub const seed_len

  // block_size returns the number of bits that the RNG can produce in a single iteration.
  pub fn (s SysRNG) block_size() int

  // r.default_rand() exposes the default behavior of the system's RNG
  // (equivalent to calling C.rand()). Recommended for testing/comparison
  // b/w V and other languages using libc and not for regular use.
  // This is also a one-off feature of SysRNG, similar to the global seed
  // situation. Other generators will not have this.
  pub fn (s SysRNG) default_rand() int

  // free should be called when the generator is no longer needed.
  pub fn (s SysRNG) free()

  // r.seed() sets the seed of the accepting SysRNG to the given data.
  pub fn (s SysRNG) seed(seed_data []u32)

  // u16 returns a uniformly distributed pseudorandom 16-bit unsigned positive `u16`.
  pub fn (s SysRNG) u16() u16

  // u32 returns a uniformly distributed pseudorandom 32-bit unsigned positive `u32`.
  pub fn (s SysRNG) u32() u32

  // u64 returns a uniformly distributed pseudorandom 64-bit unsigned positive `u64`.
  pub fn (s SysRNG) u64() u64

  // u8 returns a uniformly distributed pseudorandom 8-bit unsigned positive `u8`.
  pub fn (s SysRNG) u8() u8

  // SysRNG is the PRNG provided by default in the libc implementiation that V uses.
  pub struct SysRNG {
  }
