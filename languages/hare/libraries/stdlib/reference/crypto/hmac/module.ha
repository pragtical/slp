use crypto::hmac;

// Import `crypto::hmac` to use these exported functions.
export namespace hmac {

  // Creates a `crypto::mac::mac` that computes an HMAC using the provided hash
  // function 'h' with given 'key'. The caller must provide a 'buf' of
  // `hash::bsz` bytes. Use the BLOCKSZ constant of the given hash function to
  // allocate the memory statically.
  //
  // The caller must take extra care to call `crypto::mac::finish` when they are
  // finished using the MAC function, which, in addition to freeing state
  // associated with the MAC, will securely erase state which contains secret
  // information.
  export fn hmac(h: *hash::hash, key: const []u8, buf: []u8) state;

  // Creates a `crypto::mac::mac` that computes an HMAC with given 'key' using
  // SHA1 as underlying hash function.
  //
  // The caller must take extra care to call `crypto::mac::finish` when they are
  // finished using the MAC function, which, in addition to freeing state
  // associated with the MAC, will securely erase state which contains secret
  // information.
  export fn sha1(key: []u8) sha1state;

  // Creates a `crypto::mac::mac` that computes an HMAC with given 'key' using
  // SHA256 as underlying hash function.
  //
  // The caller must take extra care to call `crypto::mac::finish` when they are
  // finished using the MAC function, which, in addition to freeing state
  // associated with the MAC, will securely erase state which contains secret
  // information.
  export fn sha256(key: []u8) sha256state;

}
