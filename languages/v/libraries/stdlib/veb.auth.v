// `veb.auth` is a module that helps with common logic required for authentication.
module auth

  // fn (mut app App) add_token(user_id int, ip string) !string {
  pub fn (s Auth) add_token(user_id int) !string
  // Delete tokens using the `veb.auth` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s Auth) delete_tokens(user_id int) !
  // Find token using the `veb.auth` API. Use `Auth.find_token` with the auth state.
  pub fn (s Auth) find_token(value string) ?Token

  // compare_password_with_hash verifies a password using a constant-time key comparison.
  // Versioned verifiers contain their own salt; the salt argument is only used for legacy SHA256 hashes.
  // Pass an empty salt when verifying a value returned by hash_password.
  pub fn compare_password_with_hash(plain_text_password string, salt string, hashed string) bool

  // generate_salt returns 16 cryptographically random bytes encoded as hexadecimal.
  // It panics if the operating system cannot provide random bytes.
  pub fn generate_salt() string

  // hash_password generates a fresh salt and returns a self-contained password verifier.
  // Store the entire returned string; no separate salt column is needed.
  pub fn hash_password(plain_text_password string) string

  // hash_password_with_salt derives a PBKDF2-HMAC-SHA256 password verifier with 600,000 iterations.
  // The returned string contains the format version, iteration count, salt and derived key.
  // An empty salt is replaced with a freshly generated salt.
  pub fn hash_password_with_salt(plain_text_password string, salt string) string
  // New using the `veb.auth` API. Import `veb.auth` and call `auth.new`.
  pub fn new(db T) Auth[T]
  // Change the rand crypto safe seed for `auth`.
  pub fn set_rand_crypto_safe_seed()
  // Represents auth in `veb.auth`. Returned by `auth.new()`.
  pub struct Auth {
  }
  // Represents request in `veb.auth`. Inspect `client_id`, `client_secret` and `code` on an instance.
  pub struct Request {
  pub:
    // Client ID of `Request`. Example initializer: `client_id: 'client-id'`.
    client_id string
    // Client secret of `Request`. Example initializer: `client_secret: 'client-secret'`.
    client_secret string
    // Code of `Request`. Example initializer: `code: 'code'`.
    code string
    // State of `Request`. Example initializer: `state: 'state'`.
    state string
  }
  // Represents token in `veb.auth`. Returned by `auth.Auth.find_token()`.
  pub struct Token {
  pub:
    // Identifier used to distinguish this `Token` from other entries. Example initializer: `id: 7`.
    id int
    // User ID of `Token`. Example initializer: `user_id: 31`.
    user_id int
    // Value stored in this `Token` entry, represented by `string`. Returned by `auth.Auth.find_token()`.
    value string
  }
