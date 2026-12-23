use crypto::ed25519;

// Import `crypto::ed25519` to use these exported functions.
export namespace ed25519 {

  // String representation of error 'e'.
  export fn strerror(e: error) str;

  // Derives a new Ed25519 private key from a given seed. The seed must be
  // initialized to cryptographically random data; `crypto::random::` is
  // recommended for this purpose.
  export fn privkey_init(priv: []u8, seed: []u8) void;

  // Derive the public key for a given private key.
  export fn privkey_getpubkey(priv: []u8) pubkey;

  // Signs a message with a private key, returning the signature.
  export fn sign(priv: []u8, msg: []u8) [SIGNATURESZ]u8;

  // Creates a `hash::hash` function in that the message to be verified can
  // be written into. `verify` needs to be called afterwards, to verify
  // if the signature is valid for the given message.
  export fn verifier(pub: []u8, sig: []u8) (hash | invalidkey | invalidsig);

  // Given a public key, verifies a signature produced with the
  // corresponding private key for a given message, returning true if the
  // signature is valid and false otherwise.
  export fn verify_buf(pub: []u8, msg: []u8, sig: []u8) (void | error);

  // Checks if the given hash 'h' is valid.
  export fn verify(h: *hash) (void | invalidsig);

  // Converts a `pubkey` to a public `x25519::key`.
  export fn pubkey_to_x25519(epub: pubkey, xpub: *x25519::key) void;

  // Converts a `privkey` to a private `x25519::key`.
  export fn privkey_to_x25519(epriv: privkey, xpriv: *x25519::key) void;

}
