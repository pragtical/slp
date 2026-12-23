// `net.ssl` selects the default Mbed TLS backend, or OpenSSL when built with `-d use_openssl`.
module ssl

  // dial initiates a new SSL connection.
  pub fn (s SSLDialer) dial(address string) !net.Connection

  // new_ssl_conn returns a new SSLConn with the given config.
  pub fn new_ssl_conn(config SSLConnectConfig) !&SSLConn

  // create_ssl_dialer creates a dialer that will initiate SSL secured
  // connections.
  pub fn new_ssl_dialer(config SSLConnectConfig) net.Dialer

  // new_ssl_listener returns a new SSLListener with the given config.
  pub fn new_ssl_listener(saddr string, config SSLConnectConfig, options SSLListenerOptions) !&SSLListener
  // Options for SSL connect in `net.ssl`. Pass to `ssl.new_ssl_conn()` and `ssl.new_ssl_dialer()`.
  pub struct SSLConnectConfig {
  }

  // SSLDialer is a concrete instance of the Dialer interface,
  // for creating SSL socket connections.
  pub struct SSLDialer {
  }

  // SSLConn is a TLS connection. Calls on the same connection must be serialized,
  // including read, write, timeout changes, and close/shutdown, with either backend.
  // One reader and one writer must not call it concurrently.
  pub type SSLConn
  // Represents SSL listener in `net.ssl`. Returned by `ssl.new_ssl_listener()`.
  pub type SSLListener
  // Options for SSL listener in `net.ssl`. Pass to `ssl.new_ssl_listener()`.
  pub type SSLListenerOptions
