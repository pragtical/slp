// Use `import crypto.des` for des support. The module provides `encrypt_block`, `new_cipher` and `new_triple_des_cipher`.
module des

  // decrypt a block of data using the DES algorithm
  pub fn (s DesCipher) decrypt(mut dst []u8, src []u8)

  // encrypt a block of data using the DES algorithm
  pub fn (s DesCipher) encrypt(mut dst []u8, src []u8)

  // decrypt a block of data using the TripleDES algorithm
  pub fn (s TripleDesCipher) decrypt(mut dst []u8, src []u8)

  // encrypt a block of data using the TripleDES algorithm
  pub fn (s TripleDesCipher) encrypt(mut dst []u8, src []u8)

  // Encrypt one block from src into dst, using the subkeys.
  pub fn encrypt_block(subkeys []u64, mut dst []u8, src []u8)

  // NewCipher creates and returns a new cipher.Block.
  pub fn new_cipher(key []u8) cipher.Block

  // NewTripleDesCipher creates and returns a new cipher.Block.
  pub fn new_triple_des_cipher(key []u8) cipher.Block
