use crypto::aes;

// Import `crypto::aes` to use these exported functions.
export namespace aes {

  // Returns an AES `crypto::cipher::block` cipher implementation that has
  // hardware support if possible. Check `hwsupport` to see if it is available.
  //
  // The caller must call `init` to add a key to the cipher before using
  // the cipher, and must call `crypto::cipher::finish` when they are finished
  // using the cipher to securely erase any secret data stored in the cipher
  // state.
  export fn aes() block;

  // Checks whether hardware AES support is available.
  export fn hwsupport() bool;

  // Initializes the AES block with an encryption key.
  export fn init(b: *block, key: []u8) void;

}
