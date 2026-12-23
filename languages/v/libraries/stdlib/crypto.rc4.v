// Use `import crypto.rc4` for rc4 support. The module provides `new_cipher`.
module rc4

  // free the resources taken by the Cipher `c`
  pub fn (s Cipher) free()

  // reset zeros the key data and makes the Cipher unusable.good to com
  //
  // Deprecated: Reset can't guarantee that the key will be entirely removed from
  // the process's memory.
  pub fn (s Cipher) reset()

  // xor_key_stream sets dst to the result of XORing src with the key stream.
  // Dst and src must overlap entirely or not at all.
  pub fn (s Cipher) xor_key_stream(mut dst []u8, src []u8)

  // new_cipher creates and returns a new Cipher. The key argument should be the
  // RC4 key, at least 1 byte and at most 256 bytes.
  pub fn new_cipher(key []u8) !&Cipher
