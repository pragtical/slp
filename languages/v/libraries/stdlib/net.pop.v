// `net.pop` provides a synchronous POP3 client over plain TCP. It does not provide TLS; use only connections where cleartext credentials and messages are appropriate.
module pop

  // close releases the connection without QUIT (pending deletions are lost).
  pub fn (s Client) close() !

  // dele marks message n for deletion.
  // n must be positive.
  pub fn (s Client) dele(n int) !

  // list_all returns the server's LIST response (one `number octets` line per
  // message).
  pub fn (s Client) list_all() !string

  // login authenticates with USER/PASS.
  pub fn (s Client) login() !

  // quit ends the session cleanly (pending deletions take effect) and closes.
  // It also closes the connection if the QUIT command fails.
  pub fn (s Client) quit() !

  // retr returns the full RFC 5322 text of message n.
  // n must be positive. The returned text uses LF line endings.
  pub fn (s Client) retr(n int) !string

  // stat returns the message count and the mailbox size in octets.
  // Malformed numbers and values outside the int range return an error.
  pub fn (s Client) stat() !(int, int)

  // dial connects to the server and reads its greeting.
  // Credentials must not contain CR, LF, or NUL bytes.
  pub fn dial(config Config) !&Client

  // Client is a POP3 connection. Use dial, then login; quit (or close) ends it.
  pub struct Client {
  }

  // Config stores the settings used to connect a POP3 client over plain TCP.
  // TLS is not supported.
  pub struct Config {
  pub:
    // Set password when constructing `Config`. Used by `dial()`.
    password string

    // Defaults to `110` when omitted from the `Config` initializer.
    port int
    // Set server when constructing `Config`. Used by `dial()`.
    server string
    // Set username when constructing `Config`. Used by `dial()`.
    username string
  }
