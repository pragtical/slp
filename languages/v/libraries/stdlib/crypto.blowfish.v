// Use `import crypto.blowfish` for blowfish support. The module provides `expand_key`, `expand_key_with_salt`, `new_cipher` and `new_salted_cipher`.
module blowfish
  // P constant used by `crypto.blowfish`. Refer to the named constant so the value follows the selected target.
  pub const p
  // S constant used by `crypto.blowfish`. Refer to the named constant so the value follows the selected target.
  pub const s

  // encrypt encrypts the 8-byte buffer src using the key k and stores the result in dst.
  pub fn (s Blowfish) encrypt(mut dst []u8, src []u8)

  // expand_key performs a key expansion on the given Blowfish cipher.
  pub fn expand_key(key []u8, mut bf Blowfish)

  // expand_key_with_salt using salt to expand the key.
  pub fn expand_key_with_salt(key []u8, salt []u8, mut bf Blowfish)

  // new_cipher creates and returns a new Blowfish cipher.
  // The key argument should be the Blowfish key, from 1 to 56 bytes.
  pub fn new_cipher(key []u8) !Blowfish

  // new_salted_cipher returns a new Blowfish cipher that folds a salt into its key schedule.
  pub fn new_salted_cipher(key []u8, salt []u8) !Blowfish
  // Represents blowfish in `crypto.blowfish`. Pass to `blowfish.expand_key()` and `blowfish.expand_key_with_salt()`.
  pub struct Blowfish {
  pub:
    // P of `Blowfish`. Used by `expand_key()` and `expand_key_with_salt()`.
    p [18]u32
    // S of `Blowfish`. Used by `expand_key()` and `expand_key_with_salt()`.
    s [4][256]u32
  }
