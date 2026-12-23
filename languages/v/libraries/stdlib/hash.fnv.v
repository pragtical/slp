// `fnv` implements FNV-1 and FNV-1a hash functions, similar to Go's `hash/fnv`. The functions without an `a` suffix use FNV-1; those with an `a` suffix use FNV-1a. Both variants return 32-bit or 64-bit unsigned integer digests. They are non-cryptographic hashes, so they are unsuitable for authentication or password storage.
module fnv

  // 32-bit constants.
  pub const offset32

  // 64-bit constants.
  pub const offset64
  // Prime32 in `hash.fnv`, defined as `u32(16777619)`.
  pub const prime32
  // Prime64 in `hash.fnv`, defined as `u64(1099511628211)`.
  pub const prime64

  // new32 returns a new 32-bit FNV-1 hasher state (offset).
  pub fn new32() u32

  // new32a returns a new 32-bit FNV-1a hasher state.
  pub fn new32a() u32

  // new64 returns a new 64-bit FNV-1 hasher state (offset).
  pub fn new64() u64

  // new64a returns a new 64-bit FNV-1a hasher state.
  pub fn new64a() u64

  // sum32 computes FNV-1 of data.
  pub fn sum32(data []u8) u32

  // sum32a computes FNV-1a of data.
  pub fn sum32a(data []u8) u32

  // sum64 computes FNV-1 of data.
  pub fn sum64(data []u8) u64

  // sum64a computes FNV-1a of data.
  pub fn sum64a(data []u8) u64

  // write32 updates h with data using FNV-1.
  pub fn write32(h u32, data []u8) u32

  // write32a updates h with data using FNV-1a.
  pub fn write32a(h u32, data []u8) u32

  // write64 updates h with data using FNV-1.
  pub fn write64(h u64, data []u8) u64

  // write64a updates h with data using FNV-1a.
  pub fn write64a(h u64, data []u8) u64
