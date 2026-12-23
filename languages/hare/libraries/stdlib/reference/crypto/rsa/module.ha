use crypto::rsa;

// Import `crypto::rsa` to use these exported functions.
export namespace rsa {

  // Converts an `error` into a human-friendly string representation.
  export fn strerror(err: error) str;

  // Initializes a public key from given `pubparams` 'x'. The data format
  // of 'pubkey' is subject to change and must not be used to serialize the key.
  // `PUBKEYSZ` defines the required size to store a key of `BITSZ`.
  //
  // If given key does not fit into 'pubkey' or is too small, `errors::overflow`
  // is returned. Returns `errors::invalid`, if given key parameters are
  // invalid. Returns the number of bytes written to 'pubkey' on success.
  export fn pubkey_init(pubkey: []u8, x: pubparams) (size | error);

  // Returns the length of the modulus 'n' of given public key.
  export fn pubkey_nbitlen(pubkey: []u8) size;

  // Returns the public key parameters, borrowed from given 'pubkey'.
  export fn pubkey_params(pubkey: []u8) pubparams;

  // Initializes the private key 'privkey' using the values from 'x'. 'nbitlen' of
  // 'x' may be omitted, if the modulus 'n' is passed. All other values of 'x'
  // must be present. If 'x' is missing 'dp' and 'dq' use `privkey_initd`.
  //
  // In case of invalid parameters or if the key is too small, `errors::invalid`
  // is returned. If the key does not fit 'privkey', `errors::overflow` is
  // returned. On success the number of bytes written to 'privkey' is returned.
  export fn privkey_init(privkey: []u8, x: privparams, n: []u8...) (size | error);

  // Initializes the private key 'privkey' using the values from 'x' and the
  // secret exponent 'd'. 'dp' and 'dq' will be derived from 'p' and 'q' of 'x'.
  // 'nbitlen' of 'x' may be omitted, if the modulus 'n' is passed. 'x' must
  // provide 'iq'.
  //
  // In case of invalid parameters or if the key is too small, `errors::invalid`
  // is returned. If the key does not fit 'privkey', `errors::overflow` is
  // returned. On success the number of bytes written to 'privkey' is returend.
  export fn privkey_initd(privkey: []u8, x: privparams, d: []u8, n: []u8...) (size | error);

  // Returns the private key parameters borrowed from 'privkey'.
  export fn privkey_params(privkey: []u8) privparams;

  // Returns the length of the modulus 'n'.
  export fn privkey_nbitlen(privkey: []u8) size;

  // Returns the number of bytes that are required to store a value modulo 'n'.
  export fn privkey_nsize(privkey: []u8) size;

  // Verifies a PKCS#1 v1.5 signature given a public key 'pubkey', the message
  // hash 'msghash', the signature 'sig' and the hash algorithm 'algo'. 'algo'
  // must reflect the hash algorithm 'sig' was created with.
  //
  // A temporary buffer 'buf' of size `PKCS1_VERIFYBUFSZ` must be provided.
  export fn pkcs1_verify(pubkey: []u8, msghash: []u8, sig: []u8, algo: pkcs1_hashalgo, buf: []u8) (void | error);

  // Signs a message hash 'msghash' using the PKCS#1 V1.5 signature scheme. The
  // signature will be written to 'sig' which must be in the the size of the
  // modulus n (see `privkey_nsize`). 'algo' defines the hash algorithm
  // 'msghash' was created with.
  //
  // A temporary buffer 'buf' of size `PKCS1_SIGNBUFSZ`  must be provided.
  export fn pkcs1_sign(priv: []u8, msghash: []u8, sig: []u8, algo: pkcs1_hashalgo, buf: []u8) (void | error);

  // Signs the hash 'msghash' using the private key 'privkey' by applying the PSS
  // signature scheme as defined in RFC 8017. 'sig' must be in the the size of the
  // modulus n (see `privkey_nsize`)
  //
  // It is recommended that 'hf' is the same hash function that was used to
  // generate 'msgmhash'. 'buf' needs to be at least the size of
  // `PSS_SIGNBUFSZ`. 'rand' must be an `io::reader` that returns a
  // cryptographiclly random data on read like `crypto::random::stream`. The
  // expected size of the salt is provided with 'saltsz'. Default is the maximum
  // possible salt size.
  //
  // Returns `errors::invalid`, if one of the parameters are invalid.
  // `errors::overflow` is returned, if 'buf' is to small. Errors that occur by
  // reading from 'rand' are returned as `io::error`.
  export fn pss_sign(privkey: []u8, msghash: []u8, sig: []u8, hf: *hash::hash, rand: io::handle, buf: []u8, saltsz: (size | default) = default) (void | error | io::error);

  // Verifies a PSS signature 'sig' of the mesage hash 'msghash' using the public
  // key 'pupkey' as defined in RFC 8017.
  //
  // 'hf' must be the hash that was used to create the signature. 'buf' needs to
  // be at least the size of `PSS_VERIFYBUFSZ`. The expected size of the salt is
  // provided with 'saltsz'. Default is the maximum possible salt size. The
  // function will fail, if the signature's salt size does not match the expected.
  //
  // Returns `badsig`, if the signature verification fails. `errors::overflow`
  // is returned, if 'buf' is to small.
  export fn pss_verify(pubkey: []u8, msghash: []u8, sig: []u8, hf: *hash::hash, buf: []u8, saltsz: (size | default) = default) (void | error);

}
