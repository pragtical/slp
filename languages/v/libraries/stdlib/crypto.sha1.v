// Use `import crypto.sha1` for sha1 support. The module provides `hexhash`, `new` and `sum`.
module sha1

  // The blocksize of SHA-1 in bytes.
  pub const block_size

  // The size of a SHA-1 checksum in bytes.
  pub const size

  // block_size returns the block size of the checksum in bytes.
  pub fn (s Digest) block_size() int

  // checksum_into finalizes `d` and writes its checksum into the first `size`
  // bytes of `out`, without allocating. It panics if `out` is shorter than `size`.
  // Like `sum`, it consumes the state of `d`: call `reset()` or `copy_from()`
  // before writing to `d` again.
  pub fn (s Digest) checksum_into(mut out []u8)

  // copy_from overwrites the state of `d` with the state of `src`, without allocating.
  // Afterwards `d` continues from the data that was written to `src` so far.
  pub fn (s Digest) copy_from(src &Digest)

  // free the resources taken by the Digest `d`
  pub fn (s Digest) free()

  // reset the state of the Digest `d`
  pub fn (s Digest) reset()

  // size returns the size of the checksum in bytes.
  pub fn (s Digest) size() int

  // sum returns a copy of the generated sum of the bytes in `b_in`.
  pub fn (s Digest) sum(b_in []u8) []u8

  // write writes the contents of `p_` to the internal hash representation.
  pub fn (s Digest) write(p_ []u8) !int

  // hexhash returns a hexadecimal SHA1 hash sum `string` of `s`.
  pub fn hexhash(s string) string

  // new returns a new Digest (implementing hash.Hash) computing the SHA1 checksum.
  pub fn new() &Digest

  // sum returns the SHA-1 checksum of the bytes passed in `data`.
  pub fn sum(data []u8) []u8
