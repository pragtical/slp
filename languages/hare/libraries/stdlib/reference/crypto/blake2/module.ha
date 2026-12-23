use crypto::blake2;

// Import `crypto::blake2` to use these exported functions.
export namespace blake2 {

  // Creates a `hash::hash` which computes a BLAKE2b hash with a given key and a
  // given hash size. The size must be between 1 and `SZ2B_512`, inclusive. The
  // key must be at most `MAXKEYSZ2B` bytes. If this function is used to hash
  // sensitive information, the caller should call `hash::close` to erase
  // sensitive data from memory after use; if not, the use of `hash::close` is
  // optional.
  export fn blake2b(key: []u8, sz: size) digest2b;

  // Creates a `hash::hash` which computes a BLAKE2s hash with a given key and a
  // given hash size. The size must be between 1 and `SZ2S_256`, inclusive. The
  // key must be at most `MAXKEYSZ2S` bytes. If this function is used to hash
  // sensitive information, the caller should call `hash::close` to erase
  // sensitive data from memory after use; if not, the use of `hash::close` is
  // optional.
  export fn blake2s(key: []u8, sz: size) digest2s;

}
