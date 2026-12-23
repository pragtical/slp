use crypto::keystore;

// Import `crypto::keystore` to use these exported functions.
export namespace keystore {

  // Creates a new secure key. The caller should clear the secret buffer with
  // `bytes::zero` after initialization.
  export fn newkey(buf: []u8, name: str) (key | nomem | errors::error);

  // Destroys a secure key.
  export fn destroy(key: key) void;

  // Reads secret data from a secure key. When the caller is done using the secret
  // buffer, they should use `bytes::zero` to securely wipe the buffer memory.
  export fn read(key: key, buf: []u8) size;

}
