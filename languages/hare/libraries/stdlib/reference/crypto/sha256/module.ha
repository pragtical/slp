use crypto::sha256;

// Import `crypto::sha256` to use these exported functions.
export namespace sha256 {

  // Creates a `hash::hash` which computes a SHA-256 hash. If this function is
  // used to hash sensitive information, the caller should call `hash::close` to
  // erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha256() state;

}
