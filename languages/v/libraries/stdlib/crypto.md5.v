// Use `import crypto.md5` for md5 support. The module provides `hexhash`, `new` and `sum`.
module md5

  // The blocksize of MD5 in bytes.
  pub const block_size

  // The size of an MD5 checksum in bytes.
  pub const size

  // block_size returns the block size of the checksum in bytes.
  pub fn (s Digest) block_size() int

  // free the resources taken by the Digest `d`
  pub fn (s Digest) free()

  // reset the state of the Digest `d`
  pub fn (s Digest) reset()

  // size returns the size of the checksum in bytes.
  pub fn (s Digest) size() int

  // sum returns the md5 sum of the bytes in `b_in`.
  pub fn (s Digest) sum(b_in []u8) []u8

  // write writes the contents of `p_` to the internal hash representation.
  pub fn (s Digest) write(p_ []u8) !int

  // hexhash returns a hexadecimal MD5 hash sum `string` of `s`.
  // Example: assert md5.hexhash('V') == '5206560a306a2e085a437fd258eb57ce'
  pub fn hexhash(s string) string

  // new returns a new Digest (implementing hash.Hash) computing the MD5 checksum.
  pub fn new() &Digest

  // sum returns the MD5 checksum of the data.
  pub fn sum(data []u8) []u8
