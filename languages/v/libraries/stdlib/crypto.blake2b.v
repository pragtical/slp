// `Digest.checksum()` returns a snapshot of the current hash without modifying the digest. Repeated calls return the same bytes, and subsequent `write()` calls continue hashing. This applies to keyed and unkeyed digests.
module blake2b

  // block_size is the block size, in bytes, of the Blake2b hash functions.
  pub const block_size

  // size160 is the size, in bytes, of a Blake2b 160 checksum.
  pub const size160

  // size256 is the size, in bytes, of a Blake2b 256 checksum.
  pub const size256

  // size384 is the size, in bytes, of a Blake2b 384 checksum.
  pub const size384

  // size512 is the size, in bytes, of a Blake2b 512 checksum.
  pub const size512

  // checksum returns the current hash without changing the digest; more bytes may be written.
  pub fn (s Digest) checksum() []u8

  // string makes a formatted string representation of a Digest structure
  pub fn (s Digest) str() string

  // write adds bytes to the hash
  pub fn (s Digest) write(data []u8) !

  // new160 initializes the digest structure for a Blake2b 160 bit hash
  pub fn new160() !&Digest

  // new256 initializes the digest structure for a Blake2b 256 bit hash
  pub fn new256() !&Digest

  // new384 initializes the digest structure for a Blake2b 384 bit hash
  pub fn new384() !&Digest

  // new512 initializes the digest structure for a Blake2b 512 bit hash
  pub fn new512() !&Digest

  // new_digest creates an initialized digest structure based on
  // the hash size and whether or not you specify a MAC key.
  //
  // hash_size - the number of bytes in the generated hash.
  //     Legal values are between 1 and 64.
  //
  // key - key used for generating a prefix MAC.  A zero length
  //     key is used for just generating a hash.  A key of 1 to
  //     64 bytes can be used for generating a prefix MAC.
  pub fn new_digest(hash_size u8, key []u8) !&Digest

  // new_pmac160 initializes the digest structure for a Blake2b 160 bit prefix MAC
  pub fn new_pmac160(key []u8) !&Digest

  // new_pmac256 initializes the digest structure for a Blake2b 256 bit prefix MAC
  pub fn new_pmac256(key []u8) !&Digest

  // new_pmac384 initializes the digest structure for a Blake2b 384 bit prefix MAC
  pub fn new_pmac384(key []u8) !&Digest

  // new_pmac512 initializes the digest structure for a Blake2b 512 bit prefix MAC
  pub fn new_pmac512(key []u8) !&Digest

  // pmac160 returns the Blake2b 160 bit prefix MAC of the data.
  pub fn pmac160(data []u8, key []u8) []u8

  // pmac256 returns the Blake2b 256 bit prefix MAC of the data.
  pub fn pmac256(data []u8, key []u8) []u8

  // pmac384 returns the Blake2b 384 bit prefix MAC of the data.
  pub fn pmac384(data []u8, key []u8) []u8

  // pmac512 returns the Blake2b 512 bit prefix MAC of the data.
  pub fn pmac512(data []u8, key []u8) []u8

  // sum160 returns the Blake2b 160 bit checksum of the data.
  pub fn sum160(data []u8) []u8

  // sum256 returns the Blake2b 256 bit checksum of the data.
  pub fn sum256(data []u8) []u8

  // sum384 returns the Blake2b 384 bit checksum of the data.
  pub fn sum384(data []u8) []u8

  // sum512 returns the Blake2b 512 bit checksum of the data.
  pub fn sum512(data []u8) []u8
