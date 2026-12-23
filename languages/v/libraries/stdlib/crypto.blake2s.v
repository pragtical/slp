// `Digest.checksum()` returns a snapshot of the current hash without modifying the digest. Repeated calls return the same bytes, and subsequent `write()` calls continue hashing. This applies to keyed and unkeyed digests.
module blake2s

  // block_size is the block size, in bytes, of the Blake2s hash functions.
  pub const block_size

  // size128 is the size, in bytes, of a Blake2s 128 checksum.
  pub const size128

  // size160 is the size, in bytes, of a Blake2s 160 checksum.
  pub const size160

  // size224 is the size, in bytes, of a Blake2s 224 checksum.
  pub const size224

  // size256 is the size, in bytes, of a Blake2s 256 checksum.
  pub const size256

  // checksum returns the current hash without changing the digest; more bytes may be written.
  pub fn (s Digest) checksum() []u8

  // string makes a formatted string representation of a Digest structure
  pub fn (s Digest) str() string

  // write adds bytes to the hash
  pub fn (s Digest) write(data []u8) !

  // new126 initializes the digest structure for a Blake2s 128 bit hash
  pub fn new128() !&Digest

  // new160 initializes the digest structure for a Blake2s 160 bit hash
  pub fn new160() !&Digest

  // new224 initializes the digest structure for a Blake2s 224 bit hash
  pub fn new224() !&Digest

  // new256 initializes the digest structure for a Blake2s 256 bit hash
  pub fn new256() !&Digest

  // new_digest creates an initialized digest structure based on
  // the hash size and whether or not you specify a MAC key.
  //
  // hash_size - the number of bytes in the generated hash.
  //     Legal values are between 1 and 32.
  //
  // key - key used for generating a prefix MAC.  A zero length
  //     key is used for just generating a hash.  A key of 1 to
  //     32 bytes can be used for generating a prefix MAC.
  pub fn new_digest(hash_size u8, key []u8) !&Digest

  // new_pmac128 initializes the digest structure for a Blake2s 128 bit prefix MAC
  pub fn new_pmac128(key []u8) !&Digest

  // new_pmac160 initializes the digest structure for a Blake2s 160 bit prefix MAC
  pub fn new_pmac160(key []u8) !&Digest

  // new_pmac224 initializes the digest structure for a Blake2s 224 bit prefix MAC
  pub fn new_pmac224(key []u8) !&Digest

  // new_pmac256 initializes the digest structure for a Blake2s 256 bit prefix MAC
  pub fn new_pmac256(key []u8) !&Digest

  // pmac128 returns the Blake2s 128 bit prefix MAC of the data.
  pub fn pmac128(data []u8, key []u8) []u8

  // pmac160 returns the Blake2s 160 bit prefix MAC of the data.
  pub fn pmac160(data []u8, key []u8) []u8

  // pmac224 returns the Blake2s 224 bit prefix MAC of the data.
  pub fn pmac224(data []u8, key []u8) []u8

  // pmac256 returns the Blake2s 256 bit prefix MAC of the data.
  pub fn pmac256(data []u8, key []u8) []u8

  // sum128 returns the Blake2s 128 bit checksum of the data.
  pub fn sum128(data []u8) []u8

  // sum160 returns the Blake2s 160 bit checksum of the data.
  pub fn sum160(data []u8) []u8

  // sum224 returns the Blake2s 224 bit checksum of the data.
  pub fn sum224(data []u8) []u8

  // sum256 returns the Blake2s 256 bit checksum of the data.
  pub fn sum256(data []u8) []u8
