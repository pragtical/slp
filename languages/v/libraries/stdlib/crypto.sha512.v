// Use `import crypto.sha512` for sha512 support. The module provides `hexhash`, `hexhash_384`, `hexhash_512_224` and `hexhash_512_256`.
module sha512

  // block_size is the block size, in bytes, of the SHA-512/224,
  // SHA-512/256, SHA-384 and SHA-512 hash functions.
  pub const block_size

  // size is the size, in bytes, of a SHA-512 checksum.
  pub const size

  // size224 is the size, in bytes, of a SHA-512/224 checksum.
  pub const size224

  // size256 is the size, in bytes, of a SHA-512/256 checksum.
  pub const size256

  // size384 is the size, in bytes, of a SHA-384 checksum.
  pub const size384

  // block_size returns the block size of the checksum in bytes.
  pub fn (s Digest) block_size() int

  // checksum_into finalizes `d` and writes its checksum into the first `d.size()`
  // bytes of `out`, without allocating. It panics if `out` is shorter than `d.size()`.
  // Like `sum512`, it consumes the state of `d`: call `reset()` or `copy_from()`
  // before writing to `d` again.
  pub fn (s Digest) checksum_into(mut out []u8)

  // copy_from overwrites the state of `d` with the state of `src`, without allocating.
  // Afterwards `d` computes the same kind of checksum (SHA-512, SHA-384, SHA-512/224
  // or SHA-512/256) as `src`, and continues from the data that was written to `src` so far.
  pub fn (s Digest) copy_from(src &Digest)

  // free the resources taken by the Digest `d`
  pub fn (s Digest) free()

  // reset the state of the Digest `d`
  pub fn (s Digest) reset()

  // size returns the size of the checksum in bytes.
  pub fn (s Digest) size() int

  // sum returns the SHA512 or SHA384 checksum of digest with the data bytes in `b_in`
  pub fn (s Digest) sum(b_in []u8) []u8

  // write writes the contents of `p_` to the internal hash representation.
  pub fn (s Digest) write(p_ []u8) !int

  // hexhash returns a hexadecimal SHA512 hash sum `string` of `s`.
  pub fn hexhash(s string) string

  // hexhash_384 returns a hexadecimal SHA384 hash sum `string` of `s`.
  pub fn hexhash_384(s string) string

  // hexhash_512_224 returns a hexadecimal SHA512/224 hash sum `string` of `s`.
  pub fn hexhash_512_224(s string) string

  // hexhash_512_256 returns a hexadecimal 512/256 hash sum `string` of `s`.
  pub fn hexhash_512_256(s string) string

  // new returns a new Digest (implementing hash.Hash) computing the SHA-512 checksum.
  pub fn new() &Digest

  // new384 returns a new Digest (implementing hash.Hash) computing the SHA-384 checksum.
  pub fn new384() &Digest

  // new512_224 returns a new Digest (implementing hash.Hash) computing the SHA-512/224 checksum.
  pub fn new512_224() &Digest

  // new512_256 returns a new Digest (implementing hash.Hash) computing the SHA-512/256 checksum.
  pub fn new512_256() &Digest

  // sum384 returns the SHA384 checksum of the data.
  pub fn sum384(data []u8) []u8

  // sum512 returns the SHA512 checksum of the data.
  pub fn sum512(data []u8) []u8

  // sum512_224 returns the Sum512/224 checksum of the data.
  pub fn sum512_224(data []u8) []u8

  // sum512_256 returns the Sum512/256 checksum of the data.
  pub fn sum512_256(data []u8) []u8
