use crypto::salsa;

// Import `crypto::salsa` to use these exported functions.
export namespace salsa {

  // Create a Salsa20 or XSalsa20 stream. Must be initialized with either
  // `salsa20_init` or `xsalsa20_init`, and must be closed with `io::close`
  // after use to wipe sensitive data from memory.
  export fn salsa20() stream;

  // Initialize a Salsa20 stream.
  export fn salsa20_init(s: *stream, h: io::handle, key: []u8, nonce: []u8) void;

  // Initialize an XSalsa20 stream. XSalsa20 differs from Salsa20 via the use of a
  // larger nonce parameter.
  export fn xsalsa20_init(s: *stream, h: io::handle, key: []u8, nonce: []u8) void;

  // Derives a new key from 'key' and 'nonce' as used during XSalsa20
  // initialization. This function may only be used for specific purposes
  // such as X25519 key derivation. Do not use if in doubt.
  export fn hsalsa20(out: []u8, key: []u8, nonce: []u8) void;

  // Advances the key stream to "seek" to a future state by 'counter' times
  // `BLOCKSZ`.
  export fn setctr(s: *stream, counter: u64) void;

}
