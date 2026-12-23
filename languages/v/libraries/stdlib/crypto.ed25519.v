// `crypto.ed25519` implements the `ed25519` public key digital signature algorithm for the V Language. The module is ported from the `Go` version of `crypto.ed25519`.
module ed25519

  // private_key_size is the sizeof private keys in bytes
  pub const private_key_size

  // public_key_size is the sizeof public keys in bytes
  pub const public_key_size

  // seed_size is the size of private key seeds in bytes
  pub const seed_size

  // signature_size is the size of signatures generated and verified by this modules, in bytes.
  pub const signature_size

  // currentyly x not `crypto.PrivateKey`
  pub fn (s PrivateKey) equal(x []u8) bool

  // public_key returns the []u8 corresponding to priv.
  pub fn (s PrivateKey) public_key() PublicKey

  // seed returns the private key seed corresponding to priv.
  // RFC 8032's private keys correspond to seeds in this module.
  pub fn (s PrivateKey) seed() []u8

  // sign signs the given message with priv.
  pub fn (s PrivateKey) sign(message []u8) ![]u8

  // equal reports whether p and x have the same value.
  pub fn (s PublicKey) equal(x []u8) bool

  // generate_key generates a public/private key pair entropy using `crypto.rand`.
  pub fn generate_key() !(PublicKey, PrivateKey)

  // new_key_from_seed calculates a private key from a seed. private keys of RFC 8032
  // correspond to seeds in this module
  pub fn new_key_from_seed(seed []u8) PrivateKey

  // sign`signs the message with privatekey and returns a signature
  pub fn sign(privatekey PrivateKey, message []u8) ![]u8

  // verify reports whether sig is a valid signature of message by publickey.
  pub fn verify(publickey PublicKey, message []u8, sig []u8) !bool

  // PrivateKey is Ed25519 private keys
  pub type PrivateKey

  // `PublicKey` is Ed25519 public keys.
  pub type PublicKey
