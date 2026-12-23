use crypto::argon2;

// Import `crypto::argon2` to use these exported functions.
export namespace argon2 {

  // Computes an argon2d hash, writing the digest to 'dest'. A 'salt' length of 16
  // bytes is recommended, and 8 bytes is the minimum. A 'dest' length of 32 bytes
  // is recommended, and 4 bytes is the minimum.
  //
  // The argon2d mode uses data-dependent memory access and is suitable for
  // applications with no threats of side-channel timing attacks.
  export fn argon2d(dest: []u8, password: []u8, salt: []u8, cfg: *conf) (void | nomem);

  // Computes an argon2i hash, writing the digest to 'dest'. A 'salt' length of 16
  // bytes is recommended, and 8 bytes is the minimum. A 'dest' length of 32 bytes
  // is recommended, and 4 bytes is the minimum.
  //
  // The argon2i mode uses data-independent memory access and is suitable for
  // password hashing and key derivation. It makes more passes over memory to
  // protect from trade-off attacks.
  export fn argon2i(dest: []u8, password: []u8, salt: []u8, cfg: *conf) (void | nomem);

  // Computes an argon2id hash, writing the digest to 'dest'. A 'salt' length of
  // 16 bytes is recommended, and 8 bytes is the minimum. A 'dest' length of 32
  // bytes is recommended, and 4 bytes is the minimum.
  //
  // The argon2id mode works by using argon2i for the first half of the first pass
  // and argon2d further on. It provides therefore protection from side-channel
  // attacks and brute-force cost savings due to memory trade-offs.
  //
  // If you are unsure which variant to use, argon2id is recommended.
  export fn argon2id(dest: []u8, password: []u8, salt: []u8, cfg: *conf) (void | nomem);

}
