use crypto::ecdh;

// Import `crypto::ecdh` to use these exported functions.
export namespace ecdh {

  // Creates an uninitialized p256 key. The curve is also known as secp256r1 or
  // prime256. The key must be initialized using `newkey`.
  export fn p256() p256key;

  // Creates an uninitialized p384 key. The curve is also known as secp384r1. The
  // key must be initialized using `newkey`.
  export fn p384() p384key;

  // Creates an unitialized p521 key. The curve is also known as secp521r1. The
  // key must be initialized using `newkey`.
  export fn p521() p521key;

  // Generates a key seeding from the 'rand' stream and stores it in 'priv'.
  // 'rand' must be a cryptographic random generator like
  // `crypto::random::stream`. Make sure to call `privkey_finish` when done
  // to erase any secret data from memory.
  export fn newkey(priv: *privkey, rand: io::handle) (void | io::error);

  // Erases key parameters from memory.
  export fn privkey_finish(priv: *privkey) void;

  // Derives the public key from given 'priv' and stores it into 'pub'. Returns
  // the number of key bytes written to 'pub'.
  export fn pubkey(pub: []u8, priv: *privkey) size;

  // Derives a shared secret with the private key 'priv' and the peer's public
  // key 'pub' and stores it in 'shared'.
  export fn derive(shared: []u8, priv: *privkey, pub: []u8) (size | invalidkey);

}
