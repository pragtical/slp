use crypto::cipher;

// Import `crypto::cipher` to use these exported functions.
export namespace cipher {

  // Returns the block size in bytes for a `block` cipher.
  export fn blocksz(b: *block) size;

  // Returns the number of blocks that can be processed at once for a `block`
  // cipher.
  export fn nparallel(b: *block) size;

  // Encrypt up to `nparallel` blocks from 'src' and writes to 'dest'.
  export fn encrypt(b: *block, dest: []u8, src: []u8) void;

  // Decrypt up to `nparallel` blocks from 'src' and writes to 'dest'.
  export fn decrypt(b: *block, dest: []u8, src: []u8) void;

  // Creates a cipher block chaining (CBC) mode encryptor.
  //
  // The user must supply an initialization vector (IV) equal in length to the
  // block size of the underlying `block` cipher, and a temporary state buffer
  // whose size is equal to the block size times two. The module providing the
  // underlying block cipher usually provides constants which define the lengths
  // of these buffers for static allocation.
  export fn cbc_encryptor(b: *block, iv: []u8, buf: []u8) cbc_mode;

  // Creates a cipher block chaining (CBC) mode decryptor.
  //
  // The user must supply an initialization vector (IV) equal in length to the
  // block size of the underlying `block` cipher, and a temporary state buffer
  // whose size is equal to the block size times two. The module providing the
  // underlying block cipher usually provides constants which define the lengths
  // of these buffers for static allocation.
  export fn cbc_decryptor(b: *block, iv: []u8, buf: []u8) cbc_mode;

  // Encrypts given blocks with a length that is a multiple of the block size.
  // In place encryption only works if dest and src point exactly at the
  // same range.
  export fn cbc_encrypt(c: *cbc_mode, dest: []u8, src: []u8) void;

  // Decrypts given blocks with a length that is a multiple of the block size.
  // In place decryption only works if dest and src point exactly at the
  // same range.
  export fn cbc_decrypt(c: *cbc_mode, dest: []u8, src: []u8) void;

  // Discards any state associated with a block or a stream cipher algorithm,
  // securely erasing secret data from memory.
  export fn finish(a: *block) void;

  // Creates a counter mode (CTR) cipher stream which can be used for encryption
  // (by encrypting writes to the underlying handle) or decryption (or by
  // decrypting reads from the underlying handle), but not both.
  //
  // The user must supply an initialization vector (IV) equal in length to the
  // block size of the underlying `block` cipher, and a temporary state buffer
  // whose size is equal to the block size times two. The module providing the
  // underlying block cipher usually provides constants which define the lengths
  // of these buffers for static allocation.
  //
  // The user must call `io::close` when they are done using the stream to
  // securely erase secret information stored in the stream state. This will also
  // finish the underlying `block` cipher.
  export fn ctr(h: io::handle, b: *block, iv: []u8, buf: []u8) ctr_stream;

  // Creates a Galois Counter Mode (GCM) io::stream which can be used for
  // encryption (by encrypting writes to the underlying handle) or decryption (or
  // by decrypting reads from the underlying handle), but not both. `gcm_init`
  // must be called to initialize the stream, before reading or writing. To
  // authenticate the encrypted data an authentication tag must be created using
  // `gcm_seal` after the encryption step. The authentication tag must be passed
  // to `gcm_verify` after decryption to make sure that the encrypted and
  // additional data were not modified. In case of a verification fail the
  // decrypted data must not be trusted and hence discarded.
  //
  // A maximum of 2**36-32 bytes may be encrypted.
  //
  // The user must call `io::close` when they are done using the stream to
  // securely erase secret information stored in the stream state. Close will
  // also finish the 'block' provided by `gcm_init`. If the 'block' should
  // not be finished, `gcm_unlink_block` must be called before close.
  export fn gcm() gcmstream;

  // Initialises the gcmstream. The data will be encrypted to or encrypted from
  // the given 'handle' The implementation only supports a block cipher 'b' with a
  // block size of 16 bytes. The initialization vector (nonce) 'iv' must not be
  // empty. The recommended size is 12 bytes if efficiency is critical.
  // The additional data 'ad' will be authenticated but not encrypted.
  // 'ad' will not be written to the underlying handle.
  export fn gcm_init(s: *gcmstream, handle: io::handle, b: *block, iv: const []u8, ad: const []u8) void;

  // Finishes encryption and returns the authentication tag. After calling seal,
  // the user must not write any more data to the stream.
  export fn gcm_seal(s: *gcmstream, tag: []u8) void;

  // Verifies the authentication tag against the decrypted data. Must be called
  // after reading all data from the stream to ensure that the data was not
  // modified. If the data was modified, `errors::invalid` will be returned and
  // the data must not be trusted.
  export fn gcm_verify(s: *gcmstream, tag: []u8) (void | errors::invalid);

  // Unlinks the 'block' provided by `gcm_init` to avoid finishing it when
  // calling `io::close` on the stream.
  export fn gcm_unlink_block(s: *gcmstream) void;

}
