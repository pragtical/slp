// Use `import crypto.bcrypt` for bcrypt support. The module provides `compare_hash_and_password`, `generate_from_password`, `generate_salt` and `Hashed`.
module bcrypt

  // Use `bcrypt.default_cost` for the declared value `10`.
  pub const default_cost

  // Use `bcrypt.encoded_hash_size` for the declared value `31`.
  pub const encoded_hash_size

  // Use `bcrypt.encoded_salt_size` for the declared value `22`.
  pub const encoded_salt_size
  // Major version in `crypto.bcrypt`, defined as `'2'`.
  pub const major_version

  // Use `bcrypt.max_cost` for the declared value `31`.
  pub const max_cost

  // Use `bcrypt.max_crypted_hash_size` for the declared value `23`.
  pub const max_crypted_hash_size

  // Use `bcrypt.min_cost` for the declared value `4`.
  pub const min_cost

  // Use `bcrypt.min_hash_size` for the declared value `59`.
  pub const min_hash_size
  // Minor version in `crypto.bcrypt`, defined as `'a'`.
  pub const minor_version

  // Use `bcrypt.salt_length` for the declared value `16`.
  pub const salt_length

  // free the resources taken by the Hashed `h`
  pub fn (s Hashed) free()

  // compare_hash_and_password compares a bcrypt hashed password with its possible hashed version.
  pub fn compare_hash_and_password(password []u8, hashed_password []u8) !

  // generate_from_password return a bcrypt string from Hashed struct.
  pub fn generate_from_password(password []u8, cost int) !string

  // generate_salt generate a string to be treated as a salt.
  pub fn generate_salt() string
  // Represents hashed in `crypto.bcrypt`. Available operations include `free`.
  pub struct Hashed {
  }
