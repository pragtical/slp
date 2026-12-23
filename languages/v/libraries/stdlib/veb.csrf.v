// This module implements the [double submit cookie][owasp] technique to protect routes from CSRF attacks.
module csrf

  // clear_csrf_token expires the CSRF cookie using the context's configured cookie name and path.
  pub fn (s CsrfContext) clear_csrf_token(mut user_context T)

  // csrf_token_input returns an HTML hidden input containing the csrf token
  pub fn (s CsrfContext) csrf_token_input() veb.RawHtml

  // set_token generates a new csrf_token and adds a Cookie to the response
  pub fn (s CsrfContext) set_csrf_token(mut user_context T) string

  // middleware returns a handler that you can use with veb's middleware
  pub fn middleware(config CsrfConfig) veb.MiddlewareOptions[T]

  // protect returns false and sends an http 401 response when the csrf verification
  // fails. protect will always return true if the current request method is in
  // `config.safe_methods`.
  pub fn protect(mut ctx veb.Context, config &CsrfConfig) bool

  // set_token returns the csrftoken and sets an encrypted cookie with the hmac of
  // `config.get_secret` and the csrftoken
  pub fn set_token(mut ctx veb.Context, config &CsrfConfig) string
  // Options for csrf in `veb.csrf`. Pass to `csrf.middleware()` and `csrf.protect()`.
  pub struct CsrfConfig {
  pub:

    // which hosts are allowed, enforced by checking the Origin and Referer header
    // if allowed_hosts contains '*' the check will be skipped.
    // Subdomains need to be included separately: a request from `"sub.example.com"`
    //  will be rejected when `allowed_host = ['example.com']`.
    allowed_hosts []string

    // if set to true both the Referer and Origin headers must match `allowed_hosts`
    // else if either one is valid the request is accepted
    check_origin_and_referer bool
    // Set cookie domain when constructing `CsrfConfig`. Pass to `csrf.middleware()` and `csrf.protect()`.
    cookie_domain string

    // cookie options
    cookie_name string
    // Set cookie path when constructing `CsrfConfig`. Used by `set_token()`.
    cookie_path string

    // how long the cookie stays valid in seconds. Default is 30 days
    max_age int

    // how long the random part of the csrf-token should be
    nonce_length int

    // HTTP "safe" methods meaning they shouldn't alter state.
    // If a request with any of these methods is made, `protect` will always return true
    // https://datatracker.ietf.org/doc/html/rfc7231#section-4.2.1
    safe_methods []http.Method
    // Set same site when constructing `CsrfConfig`. Defaults to `.same_site_strict_mode`. Used by `set_token()`.
    same_site http.SameSite
    // Set secret when constructing `CsrfConfig`. Used by `set_token()` and `protect()`.
    secret string

    // whether the cookie can be send only over HTTPS
    secure bool

    // the name of the cookie that contains the session id
    session_cookie string

    // the name of the csrf-token in the hidden html input
    token_name string

    // enable printing verbose statements
    verbose bool
  }
  // Represents csrf context in `veb.csrf`. Available operations include `clear_csrf_token`, `csrf_token_input` and `set_csrf_token`.
  pub struct CsrfContext {
  pub:
    // Config of `CsrfContext`. Used by `set_csrf_token()` and `clear_csrf_token()`.
    config CsrfConfig

    // the csrftoken that should be placed in an html form
    csrf_token string
    // Flag indicating exempt for `CsrfContext`.
    exempt bool
  }
