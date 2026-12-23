use crypto::chacha;

// Import `crypto::chacha` to use these exported functions.
export namespace chacha {

  // Initializes a ChaCha20 state matrix.
  //
  // The block counter is initialized to zero.
  export fn init(state: *state, key: []u8, nonce: []u8) void;

  // Generate one keystream block and increment the block counter. The block
  // counter wraps around on overflow; the caller must ensure that no counter
  // value is used twice with the same key and nonce.
  export fn block(state: *state, dest: []u8, rounds: size = 20) void;

  // Creates a ChaCha20 or XChaCha20 stream cipher. Must be initialized with
  // `chacha20_init` or `xchacha20_init` prior to use, and must be closed
  // with `io::close` after use to wipe sensitive data from memory.
  export fn chacha20() stream;

  // Initialize a Chacha20 stream.
  export fn chacha20_init(s: *stream, h: io::handle, key: []u8, nonce: []u8) void;

  // Initialise a XChacha20 stream.
  export fn xchacha20_init(s: *stream, h: io::handle, key: []u8, nonce: []u8) void;

  // Derives a new key from 'key' and 'nonce' as used during XChaCha20
  // initialization. This function may only be used for specific purposes
  // such as X25519 key derivation. Do not use if in doubt.
  export fn hchacha20(out: []u8, key: []u8, nonce: []u8) void;

  // Advances the key stream to "seek" to a future state by 'counter' times
  // `BLOCKSZ`.
  export fn setctr(s: *stream, counter: u32) void;

}
