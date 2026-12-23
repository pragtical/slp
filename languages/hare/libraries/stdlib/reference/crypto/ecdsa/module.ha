use crypto::ecdsa;

// Import `crypto::ecdsa` to use these exported functions.
export namespace ecdsa {

  // Returns the size of a signature created/verifiable with given key. It is
  // `crypto::ec::pointsz` - 1 for the NIST curves.
  export fn sigsz(key: (*pubkey | *privkey)) size;

  // Verifies the signature 'sig' with message 'hash' using the public key 'pub'.
  // Returns `invalidkey` or `invalidsig` in case of error. An invalid key may
  // not be detected and causes an `invalidsig` in this case. Verification is
  // done in constant time, but may return earlier if the signature format is not
  // valid.
  export fn verify(pub: *pubkey, hash: []u8, sig: []u8) (void | error);

  // Signs hashed message 'hash' with the private key and stores it into 'sig'.
  // Returns the number of bytes written to sig on success or `invalidkey`
  // otherwise.
  //
  // The signature is done in a deterministic way according to RFC 6979, hence
  // 'hashfn' and 'hashbuf' are required. 'hashfn' can be the same as the one that
  // created 'hash', though it might not be. The overall security will be limited
  // by the weaker of the two hash functions, according to the RFC. 'hashbuf' must
  // be of size `hash::sz` of 'hashfn' * 2 + `hash::bsz` of 'hashfn'.
  //
  // For the size requirenment of 'sig' see `sigsz`.
  export fn sign(priv: *privkey, hash: []u8, hashfn: *hash::hash, hashbuf: []u8, sig: []u8) (u32 | invalidkey);

  // String representation of error 'e'.
  export fn strerror(e: error) str;

  // Creates an unitialized p256 `privkey`. The curve is also known as secp256r1
  // or prime256. The key must be initialized using `newkey`. The key must be
  // finished with `privkey_finish` to wipe it from memory.
  export fn p256priv() p256privkey;

  // Creates an unitialized p384 `privkey`. The curve is also known as
  // secp384r1. The key must be initialized using `newkey`. The key must be
  // finished with `privkey_finish` to wipe it from memory.
  export fn p384priv() p384privkey;

  // Creates an unitialized p521 `privkey`. The curve is also known as
  // secp521r1. The key must be initialized using `newkey`. The key must be
  // finished with `privkey_finish` to wipe it from memory.
  export fn p521priv() p521privkey;

  // Generates a key seeding from the 'rand' stream and stores it in 'priv'.
  // 'rand' must be a cryptographic random generator like
  // `crypto::random::stream`.
  export fn newkey(priv: *privkey, rand: io::handle) (void | io::error);

  // Returns the buffer to the encoded key. See `crypto::ec::curve` on how the
  // scalar must be encoded. The key must be valid, otherwise undefined behaviour
  // may result. The function `privkey_validate` checks if the scalar is valid
  // for given curve.
  export fn privkey_buf(priv: *privkey) []u8;

  // Checks whether 'priv' is a valid private key.
  export fn privkey_validate(priv: *privkey) (void | invalidkey);

  // Wipes private key data from memory.
  export fn privkey_finish(priv: *privkey) void;

  // Creates an unitialized p256 `pubkey`. The curve is also known as secp256r1
  // or prime256.
  export fn p256pub() p256pubkey;

  // Use `ecdsa::p384pub()` after importing `crypto::ecdsa`. The result has type `p384pubkey`.
  export fn p384pub() p384pubkey;

  // Use `ecdsa::p521pub()` after importing `crypto::ecdsa`. The result has type `p521pubkey`.
  export fn p521pub() p521pubkey;

  // Initializes the pubkey 'pub' from the coordinates 'x' and 'y' of a public
  // point.
  //
  // Does not validate if the point is on curve. `verify` will fail, if such is
  // the case.
  export fn pubkey_init(pub: *pubkey, x: []u8, y: []u8) (void | invalidkey);

  // Derives the public key from given 'priv' and stores it into 'pub'.
  export fn pubkey_derive(pub: *pubkey, priv: *privkey) void;

  // Returns the buffer to the point stored in 'pub' to be able to store or read
  // the point in encoded form. See `crypto::ec::curve` for how the point is
  // and must be encoded.
  export fn pubkey_buf(pub: *pubkey) []u8;

  // Validates if the pubkey is encoded properly. Does not check if the point is
  // on curve. `verify` will fail, if the point is not on the curve.
  export fn pubkey_validate_format(pub: *pubkey) (void | invalidkey);

  // Validates the key of 'pub' and checks whether the point is on the curve.
  // This operation is expensive and is not strictly necessary, since this is
  // done during `verify` also.
  export fn pubkey_validate(pub: *pubkey) (void | invalidkey);

}
