use crypto::mlkem;

// Import `crypto::mlkem` to use these exported functions.
export namespace mlkem {

  // Generate a new decapsulation key, drawing random bytes from a secure source.
  //
  // The decapsulation key must be kept secret.
  export fn dk768_gen(out: *dk768) void;

  // Initializes a decapsulation key from a 64-byte seed. The seed must be
  // uniformly random.
  export fn dk768_from_seed(out: *dk768, seed: []u8) void;

  // Return the decapsulation key as a 64-byte seed in the "d || z" form.
  //
  // The decapsulation key must be kept secret.
  export fn dk768_seed(key: *dk768, out: []u8) void;

  // Generates a secret key from a ciphertext and decapsulation key.
  export fn dk768_decap(key: *dk768, ciphertext: []u8, out: []u8) void;

  // Return the public encapsulation key necessary to produce ciphertexts.
  export fn dk768_ek(key: *dk768, out: *ek768) void;

  // Parse an encapsulation key from its encoded form.
  export fn ek768_decode(key: *ek768, encoded: []u8) (void | errors::invalid);

  // Return the encapsulation key as serialized bytes.
  export fn ek768_encode(key: *ek768, out: []u8) void;

  // Generate a shared key and an associated ciphertext from an encapsulation key,
  // drawing random bytes from a secure source.
  //
  // The shared key must be kept secret.
  export fn ek768_encap(key: *ek768, ciphertext: []u8, out: []u8) void;

}
