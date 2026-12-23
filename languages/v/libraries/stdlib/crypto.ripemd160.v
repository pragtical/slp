// Use `import crypto.ripemd160` for ripemd160 support. The module provides `hexhash` and `new`.
module ripemd160

  // block_size returns the block size of the checksum in bytes.
  pub fn (s Digest) block_size() int

  // free the resources taken by the Digest `d`
  pub fn (s Digest) free()

  // reset the state of the Digest `d`
  pub fn (s Digest) reset()

  // size returns the size of the checksum in bytes.
  pub fn (s Digest) size() int

  // sum returns the RIPEMD-160 sum of the bytes in `inp`.
  pub fn (s Digest) sum(inp []u8) []u8

  // write writes the contents of `p_` to the internal hash representation.
  pub fn (s Digest) write(p_ []u8) !int

  // hexhash returns a hexadecimal RIPEMD-160 hash sum `string` of `s`.
  pub fn hexhash(s string) string

  // new returns a new Digest (implementing hash.Hash) computing the RIPEMD-160 checksum.
  pub fn new() &Digest
