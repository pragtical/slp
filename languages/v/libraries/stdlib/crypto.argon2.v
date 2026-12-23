// Use `import crypto.argon2` for argon2 support. The module provides `compare_hash_and_password`, `d_key`, `default_params` and `generate_from_password`.
module argon2
  // Default key len in `crypto.argon2`, defined as `u32(32)`.
  pub const default_key_len
  // Default memory in `crypto.argon2`, defined as `u32(64 * 1024)`.
  pub const default_memory

  // Use `argon2.default_salt_len` for the declared value `16`.
  pub const default_salt_len
  // Default threads in `crypto.argon2`, defined as `u8(4)`.
  pub const default_threads
  // Default time in `crypto.argon2`, defined as `u32(3)`.
  pub const default_time
  // Version in `crypto.argon2`, defined as `u32(0x13)`.
  pub const version

  // compare_hash_and_password verifies a PHC-formatted Argon2 hash against `password`.
  pub fn compare_hash_and_password(password []u8, encoded_hash []u8) !

  // d_key derives a key from `password` and `salt` using Argon2d.
  pub fn d_key(password []u8, salt []u8, time u32, memory u32, threads u8, key_len u32) ![]u8

  // default_params returns the recommended default Argon2id password hashing parameters.
  pub fn default_params() Params

  // generate_from_password hashes `password` with default Argon2id parameters
  // and returns a PHC-formatted encoded string.
  pub fn generate_from_password(password []u8) !string

  // generate_from_password_with_params hashes `password` with Argon2id using `params`
  // and returns a PHC-formatted encoded string.
  pub fn generate_from_password_with_params(password []u8, params Params) !string

  // id_key derives a key from `password` and `salt` using Argon2id.
  pub fn id_key(password []u8, salt []u8, time u32, memory u32, threads u8, key_len u32) ![]u8

  // key derives a key from `password` and `salt` using Argon2i.
  pub fn key(password []u8, salt []u8, time u32, memory u32, threads u8, key_len u32) ![]u8

  // Params controls Argon2 password hashing output.
  pub struct Params {
  pub:
    // Set key length when constructing `Params`. Example initializer: `key_len: 24`.
    key_len u32
    // Set memory when constructing `Params`. Example initializer: `memory: 64`.
    memory u32
    // Set salt length when constructing `Params`. Example initializer: `salt_len: 16`.
    salt_len int
    // Set threads when constructing `Params`. Example initializer: `threads: 1`.
    threads u8
    // Set time when constructing `Params`. Example initializer: `time: 2`.
    time u32
  }
