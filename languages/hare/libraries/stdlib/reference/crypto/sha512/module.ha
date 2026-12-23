use crypto::sha512;

// Import `crypto::sha512` to use these exported functions.
export namespace sha512 {

  // Creates a `hash::hash` which computes a SHA-512 hash. If this function is
  // used to hash sensitive information, the caller should call `hash::close` to
  // erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha512() digest;

  // Creates a `hash::hash` which computes a SHA-512/224 hash. If this function
  // is used to hash sensitive information, the caller should call `hash::close`
  // to erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha512_224() digest;

  // Creates a `hash::hash` which computes a SHA-512/256 hash. If this function
  // is used to hash sensitive information, the caller should call `hash::close`
  // to erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha512_256() digest;

  // Creates a `hash::hash` which computes a SHA-384 hash. If this function is
  // used to hash sensitive information, the caller should call `hash::close` to
  // erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha384() digest;

}
