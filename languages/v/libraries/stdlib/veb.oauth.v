// Use `import veb.oauth` for oauth support. The module provides `TokenPostType`, `Context` and `Request`.
module oauth
  // Select one of the token post type alternatives in `veb.oauth`. Use the named variants when matching a value.
  pub enum TokenPostType
  // Read the token for `Context`.
  pub fn (s Context) get_token(code string) string
  // Represents context in `veb.oauth`. Available operations include `get_token`.
  pub struct Context {
  pub:
    // Client ID of `Context`. Example initializer: `client_id: 'client-id'`. Used by `get_token()`.
    client_id string
    // Client secret of `Context`. Example initializer: `client_secret: 'client-secret'`. Used by `get_token()`.
    client_secret string
    // Redirect URI of `Context`. Used by `get_token()`.
    redirect_uri string
    // Token post type of `Context`. Defaults to `.form`. Used by `get_token()`.
    token_post_type TokenPostType
    // Token URL of `Context`. Used by `get_token()`.
    token_url string
  }
  // Represents request in `veb.oauth`. Inspect `client_id`, `client_secret` and `code` on an instance.
  pub struct Request {
  pub:
    // Client ID of `Request`. Example initializer: `client_id: 'client-id'`.
    client_id string
    // Client secret of `Request`. Example initializer: `client_secret: 'client-secret'`.
    client_secret string
    // Code of `Request`. Example initializer: `code: 'authorization-code'`.
    code string
    // State of `Request`. Example initializer: `state: 'csrf-state'`.
    state string
  }
