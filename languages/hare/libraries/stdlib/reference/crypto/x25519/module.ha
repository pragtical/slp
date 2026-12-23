use crypto::x25519;

// Import `crypto::x25519` to use these exported functions.
export namespace x25519 {

  // Initializes a new x25519 private key from the provided 32-byte seed,
  // which should be generated with `crypto::random::`.
  export fn newkey(priv: []u8, seed: []u8) void;

  // Derives the public key from a private key prepared with `newkey`,
  // writing it to the 'pub' parameter.
  export fn pubkey(pub: []u8, priv: const []u8) void;

  // Derives a 32-byte shared key from the private key of one key-pair and
  // the public key of a second key-pair.
  export fn derive(shared: []u8, priv: []u8, pub: []u8) void;

}
