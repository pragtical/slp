use crypto::sha3;

// Import `crypto::sha3` to use these exported functions.
export namespace sha3 {

  // Creates a `hash::hash` which computes a SHA3-224 hash. If this function is
  // used to hash sensitive information, the caller should call `hash::close` to
  // erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha3_224() hash;

  // Creates a `hash::hash` which computes a SHA3-256 hash. If this function is
  // used to hash sensitive information, the caller should call `hash::close` to
  // erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha3_256() hash;

  // Creates a `hash::hash` which computes a SHA3-384 hash. If this function is
  // used to hash sensitive information, the caller should call `hash::close` to
  // erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha3_384() hash;

  // Creates a `hash::hash` which computes a SHA3-512 hash. If this function is
  // used to hash sensitive information, the caller should call `hash::close` to
  // erase sensitive data from memory after use; if not, the use of
  // `hash::close` is optional.
  export fn sha3_512() hash;

  // Creates an `io::stream` that acts as a SHAKE128 eXtendable-Output Function
  // (XOF). XOFs produce an output of unlimited size given some input data.
  //
  // let shake = sha3::shake128();
  // // Absorb some input:
  // io::write(&shake, strings::toutf8("hello "))!;
  // io::write(&shake, strings::toutf8("hare!"))!;
  //
  // // Copying the XOF copies its state:
  // let dup = shake;
  //
  // // Squeeze some output:
  // let buf: []u8 = alloc([0...], 1337);
  // io::read(&shake, buf[..42])!;
  // io::read(&shake, buf[42..])!;
  //
  // // Absorbing (i.e. writing) more input is an error:
  // assert(io::write(&shake, []) is errors::unsupported);
  //
  // All calls to `io::write` while absorbing and to `io::read` always
  // write/read the full specified buffer and never fail. If this stream is used
  // to write sensitive information, the caller should call `io::close` to erase
  // sensitive data from memory after use; if not, the use of `io::close` is
  // optional.
  export fn shake128() xof;

  // Creates an `io::stream` that acts as a SHAKE256 eXtendable-Output Function
  // (XOF). See `shake128` for more information.
  export fn shake256() xof;

}
