// Use `import crypto.sha256` for sha256 support. The module provides `hexhash`, `hexhash_224`, `new` and `new224`.
module sha256

  // The blocksize of SHA256 and SHA224 in bytes.
  pub const block_size

  // The size of a SHA256 checksum in bytes.
  pub const size

  // The size of a SHA224 checksum in bytes.
  pub const size224

  // block_size returns the block size of the checksum in bytes.
  pub fn (s Digest) block_size() int

  // checksum_into finalizes `d` and writes its checksum into the first `d.size()`
  // bytes of `out`, without allocating. It panics if `out` is shorter than `d.size()`.
  // Like `sum256`, it consumes the state of `d`: call `reset()` or `copy_from()`
  // before writing to `d` again.
  pub fn (s Digest) checksum_into(mut out []u8)

  // copy_from overwrites the state of `d` with the state of `src`, without allocating.
  // Afterwards `d` computes the same kind of checksum (SHA256 or SHA224) as `src`,
  // and continues from the data that was written to `src` so far.
  pub fn (s Digest) copy_from(src &Digest)

  // free the resources taken by the Digest `d`
  pub fn (s Digest) free()

  // reset the state of the Digest `d`
  pub fn (s Digest) reset()

  // size returns the size of the checksum in bytes.
  pub fn (s Digest) size() int

  // sum returns the SHA256 or SHA224 checksum of digest with the data.
  pub fn (s Digest) sum(b_in []u8) []u8

  // write writes the contents of `p_` to the internal hash representation.
  pub fn (s Digest) write(p_ []u8) !int

  // hexhash returns a hexadecimal SHA256 hash sum `string` of `s`.
  // Example: assert sha256.hexhash('V') == 'de5a6f78116eca62d7fc5ce159d23ae6b889b365a1739ad2cf36f925a140d0cc'
  pub fn hexhash(s string) string

  // hexhash_224 returns a hexadecimal SHA224 hash sum `string` of `s`.
  pub fn hexhash_224(s string) string

  // new returns a new Digest (implementing hash.Hash) computing the SHA256 checksum.
  pub fn new() &Digest

  // new224 returns a new Digest (implementing hash.Hash) computing the SHA224 checksum.
  pub fn new224() &Digest

  // sum returns the SHA256 checksum of the bytes in `data`.
  // Example: assert sha256.sum('V'.bytes()).len > 0 == true
  pub fn sum(data []u8) []u8

  // sum224 returns the SHA224 checksum of the data.
  pub fn sum224(data []u8) []u8

  // sum256 returns the SHA256 checksum of the data.
  pub fn sum256(data []u8) []u8
