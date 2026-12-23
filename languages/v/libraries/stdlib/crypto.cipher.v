// Use `import crypto.cipher` for cipher support. The module provides `new_cbc`, `new_cfb_decrypter`, `new_cfb_encrypter` and `new_ctr`.
module cipher

  // decrypt_blocks decrypts the blocks in `src` to `dst`.
  // Please note: `dst` is mutable for performance reasons.
  pub fn (s Cbc) decrypt_blocks(mut dst []u8, src []u8)

  // encrypt_blocks encrypts the blocks in `src_` to `dst_`.
  // Please note: `dst_` is mutable for performance reasons.
  pub fn (s Cbc) encrypt_blocks(mut dst_ []u8, src_ []u8)

  // free the resources taken by the Cbc `x`
  pub fn (s Cbc) free()

  // free the resources taken by the Cfb `x`
  pub fn (s Cfb) free()

  // xor_key_stream xors each byte in the given slice with a byte from the key stream.
  pub fn (s Cfb) xor_key_stream(mut dst []u8, src []u8)

  // free the resources taken by the Ctr `c`
  pub fn (s Ctr) free()

  // xor_key_stream xors each byte in the given slice with a byte from the key stream.
  pub fn (s Ctr) xor_key_stream(mut dst []u8, src []u8)

  // xor_key_stream xors each byte in the given slice with a byte from the key stream.
  pub fn (s Ofb) xor_key_stream(mut dst []u8, src []u8)

  // new_cbc returns a `DesCbc` which encrypts in cipher block chaining
  // mode, using the given Block. The length of iv must be the same as the
  // Block's block size.
  pub fn new_cbc(b Block, iv []u8) Cbc

  // new_cfb_decrypter returns a `Cfb` which decrypts with cipher feedback mode,
  // using the given Block. The iv must be the same length as the Block's block
  // size
  pub fn new_cfb_decrypter(b Block, iv []u8) Cfb

  // new_cfb_encrypter returns a `Cfb` which encrypts with cipher feedback mode,
  // using the given Block. The iv must be the same length as the Block's block
  // size
  pub fn new_cfb_encrypter(b Block, iv []u8) Cfb

  // new_ctr returns a Ctr which encrypts/decrypts using the given Block in
  // counter mode. The length of iv must be the same as the Block's block size.
  pub fn new_ctr(b Block, iv []u8) Ctr

  // new_ofb returns a Ofb that encrypts or decrypts using the block cipher b
  // in output feedback mode. The initialization vector iv's length must be equal
  // to b's block size.
  pub fn new_ofb(b Block, iv []u8) Ofb

  // safe_xor_bytes XORs the bytes in `a` and `b` into `dst` it does so `n` times.
  // Please note: `n` needs to be smaller or equal than the length of `a` and `b`.
  pub fn safe_xor_bytes(mut dst []u8, a []u8, b []u8, n int)

  // NOTE: Implement other versions (joe-c)
  // xor_bytes xors the bytes in a and b. The destination should have enough
  // space, otherwise xor_bytes will panic. Returns the number of bytes xor'd.
  pub fn xor_bytes(mut dst []u8, a []u8, b []u8) int

  // xor_words XORs multiples of 4 or 8 bytes (depending on architecture.)
  // The slice arguments `a` and `b` are assumed to be of equal length.
  pub fn xor_words(mut dst []u8, a []u8, b []u8)

  // AEAD provides an authenticated encryption with associated data for encryption (decryption).
  pub interface AEAD

  // A Block represents an implementation of block cipher
  // using a given key. It provides the capability to encrypt
  // or decrypt individual blocks. The mode implementations
  // extend that capability to streams of blocks.
  pub interface Block

  // A BlockMode represents a block cipher running in a block-based mode (CBC,
  // ECB etc).
  pub interface BlockMode

  // A Stream represents a stream cipher.
  pub interface Stream
