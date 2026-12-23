// On Linux, TLS socket writes suppress SIGPIPE for each send. A closed peer produces an I/O error without changing the application's SIGPIPE handler. This also applies to writes performed during TLS handshakes, reads and shutdown.
module openssl

  // accept_handshake performs the SSL handshake on the connection.
  pub fn (s SSLConn) accept_handshake() !

  // addr retrieves the local ip address and port number for this connection
  pub fn (s SSLConn) addr() !net.Addr

  // close closes the ssl connection and does cleanup
  pub fn (s SSLConn) close() !

  // connect to server using OpenSSL.
  // The socket of `tcp_conn` is switched to non-blocking mode and stays that way
  // for the life of the SSL connection: every OpenSSL call in this backend is
  // driven by a WANT_READ/WANT_WRITE retry loop that applies the configured
  // timeout via wait_for_read/wait_for_write, and a blocking socket never yields
  // WANT_READ — SSL_read() would sit in read() with no bound at all, ignoring
  // set_read_timeout() (vlang/v#28506).
  pub fn (s SSLConn) connect(mut tcp_conn net.TcpConn, hostname string) !

  // dial opens an ssl connection on hostname:port
  pub fn (s SSLConn) dial(hostname string, port int) !

  // negotiated_alpn returns the ALPN protocol selected during the TLS
  // handshake (e.g. 'h2' or 'http/1.1'), or an empty string if no protocol
  // was negotiated.
  pub fn (s SSLConn) negotiated_alpn() string

  // peer_addr retrieves the ip address and port number used by the peer
  pub fn (s SSLConn) peer_addr() !net.Addr
  // Fill the supplied buffer from the input. Use the returned count to limit the bytes consumed.
  pub fn (s SSLConn) read(mut buffer []u8) !int

  // read_timeout returns the current SSL read timeout.
  pub fn (s SSLConn) read_timeout() time.Duration

  // set_read_deadline sets an absolute deadline for subsequent reads.
  pub fn (s SSLConn) set_read_deadline(deadline time.Time)

  // set_read_timeout sets the read timeout used for subsequent SSL reads.
  // A value of 0, or net.infinite_timeout means "wait forever".
  pub fn (s SSLConn) set_read_timeout(timeout time.Duration)

  // shutdown closes the ssl connection and does cleanup
  pub fn (s SSLConn) shutdown() !
  // Socket read into pointer using the `net.openssl` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s SSLConn) socket_read_into_ptr(buf_ptr &u8, len int) !int

  // wait_for_read waits for a read io operation to be available. Pure
  // raw-socket select() on s.handle — never touches the TLS context, so it is
  // safe to call without holding any lock that guards concurrent access to the
  // context itself (see h2_pooled_transport.v).
  pub fn (s SSLConn) wait_for_read(timeout time.Duration) !

  // wait_for_write waits for a write io operation to be available. Pure
  // raw-socket select() on s.handle — never touches the TLS context, so it is
  // safe to call without holding any lock that guards concurrent access to the
  // context itself (see h2_pooled_transport.v).
  pub fn (s SSLConn) wait_for_write(timeout time.Duration) !

  // write writes data from `bytes` to the ssl connection
  pub fn (s SSLConn) write(bytes []u8) !int

  // write_ptr writes `len` bytes from `bytes` to the ssl connection
  pub fn (s SSLConn) write_ptr(bytes &u8, len int) !int

  // write_string writes a string to the ssl connection
  pub fn (s SSLConn) write_string(str string) !int

  // accept accepts a new TCP connection and performs the SSL handshake.
  pub fn (s SSLListener) accept() !&SSLConn

  // accept_without_handshake accepts a new TCP connection but does not perform the handshake yet.
  pub fn (s SSLListener) accept_without_handshake() !&SSLConn

  // shutdown shuts down the SSL listener and releases the context.
  pub fn (s SSLListener) shutdown() !

  // new_ssl_conn instance an new SSLCon struct
  pub fn new_ssl_conn(config SSLConnectConfig) !&SSLConn

  // new_ssl_listener creates a new SSLListener binding to `saddr` with `config`.
  pub fn new_ssl_listener(saddr string, config SSLConnectConfig, options SSLListenerOptions) !&SSLListener

  // new_ssl_server_conn wraps an already-established TCP connection in a
  // server-side TLS connection using `config`'s certificate. It performs the
  // TLS handshake before returning. This enables protocols that upgrade a
  // plain connection to TLS (e.g. SMTP STARTTLS). The caller retains ownership of
  // tcp_conn and must keep it open until the returned TLS connection is shut down.
  // With validate enabled, verify supplies the CA certificates trusted for client
  // authentication. alpn_protocols configures the server's protocol selection.
  pub fn new_ssl_server_conn(mut tcp_conn net.TcpConn, config SSLConnectConfig) !&SSLConn
  // Represents c in `net.openssl`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }

  // SSLConn is a TLS connection. It does not synchronize access to its TLS context.
  // Calls on the same connection must be serialized, including read, write, timeout
  // changes, and close/shutdown. One reader and one writer must not call it concurrently.
  pub struct SSLConn {
  pub:
    // Config of `SSLConn`. Returned by `openssl.SSLListener.accept()` and `openssl.SSLListener.accept_without_handshake()`.
    config SSLConnectConfig
    // Duration of `SSLConn`. Used by `shutdown()` and `connect()`.
    duration time.Duration
    // Handle of `SSLConn`. Used by `shutdown()` and `connect()`.
    handle int

    // last_write_sent reports the most recent write_ptr's progress for retry
    // decisions: 0 = provably nothing was sent (safe to replay), or -1 = the
    // count is indeterminate because a failed/retryable write may have already
    // flushed complete records to the peer (TLS cannot prove zero). On full
    // success it equals the bytes written.
    last_write_sent int
    // Flag indicating owns socket for `SSLConn`. Used by `shutdown()` and `dial()`.
    owns_socket bool
    // Read deadline of `SSLConn`. Used by `set_read_deadline()` and `socket_read_into_ptr()`.
    read_deadline time.Time
    // SSL referenced by `SSLConn`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `negotiated_alpn()` and `shutdown()`.
    ssl &C.SSL
    // Sslctx referenced by `SSLConn`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `shutdown()` and `connect()`.
    sslctx &C.SSL_CTX
  }
  // Options for SSL connect in `net.openssl`. Pass to `openssl.new_ssl_conn()` and `openssl.new_ssl_listener()`.
  pub struct SSLConnectConfig {
  pub:

    // the list of ALPN protocols to advertise, e.g. ['h2', 'http/1.1']; empty means no ALPN extension is sent
    alpn_protocols []string

    // the path to a cert.pem file, containing client certificate(s) for the request
    cert string

    // the path to a key.pem file, containing private keys for the client certificate(s)
    cert_key string

    // if true, verify, cert, and cert_key are read from memory, not from a file
    in_memory_verification bool

    // set this to true, if you want to stop requests, when their certificates are found to be invalid
    validate bool

    // the path to a rootca.pem file, containing trusted CA certificate(s)
    verify string
  }

  // SSLListener is the SSL listener implementation for OpenSSL.
  pub struct SSLListener {
  }

  // SSLListenerOptions configures the TCP listener used by an SSLListener.
  pub struct SSLListenerOptions {
  pub:
    // Set family when constructing `SSLListenerOptions`. Defaults to `.unspec`.
    family net.AddrFamily
  }
