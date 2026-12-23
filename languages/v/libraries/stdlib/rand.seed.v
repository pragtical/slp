// Use `import rand.seed` for seed support. The module provides `time_seed_32`, `time_seed_64` and `time_seed_array`.
module seed

  // time_seed_32 returns a 32-bit seed generated from system time.
  pub fn time_seed_32() u32

  // time_seed_64 returns a 64-bit seed generated from system time.
  pub fn time_seed_64() u64

  // time_seed_array returns the required number of u32s generated from system time.
  pub fn time_seed_array(count int) []u32
