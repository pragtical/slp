use crypto::random;

// Import `crypto::random` to use these exported functions.
export namespace random {

  // Fills the given buffer with cryptographically random data. If the system is
  // unable to provide random data, abort. If you need to handle errors or want to
  // use whatever random data the system can provide, even if less than the
  // requested amount, use `stream` instead.
  export fn buffer(buf: []u8) void;

}
