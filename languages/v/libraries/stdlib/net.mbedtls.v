// With `validate: true` and an empty `verify`, SSL clients load trusted CA certificates from `SSL_CERT_FILE` when it names an existing file, or from the first available common system CA bundle. Initialization fails if no bundle is found or the selected bundle cannot be loaded. Set `verify` explicitly to select a CA file or in-memory CA certificates instead. Loading a CA bundle does not configure a client certificate. Servers that request optional client authentication can accept clients without `cert` and `cert_key`.
module mbedtls

  // MbedtlsMdType names the subset of mbedtls_md_type_t (md.h) this module's
  // signature-verification functions accept, as the exact enum values mbedTLS
  // itself defines (confirmed against the vendored header, not assumed) --
  // TLS 1.3's three mandatory-to-implement hash algorithms for
  // CertificateVerify (RFC 8446 §4.2.3: ecdsa_secp256r1_sha256 and the three
  // rsa_pss_rsae_* schemes) and nothing else, since nothing else is used
  // anywhere in this codebase yet.
  pub enum MbedtlsMdType

  // cleanup frees the SSL certificates
  pub fn (s SSLCerts) cleanup()

  // addr retrieves the local ip address and port number for this connection
  pub fn (s SSLConn) addr() !net.Addr

  // close terminates the ssl connection and does cleanup
  pub fn (s SSLConn) close() !

  // complete_handshake finishes the TLS server handshake on a conn returned by
  // accept_raw_with_timeout, waiting up to `timeout`, then restores blocking mode
  // and the blocking bio. It never calls shutdown: on any error it returns and the
  // caller owns cleanup (so the conn is shut down exactly once, by the caller).
  pub fn (s SSLConn) complete_handshake(timeout time.Duration) !

  // connect sets up an ssl connection on an existing TCP connection
  pub fn (s SSLConn) connect(mut tcp_conn net.TcpConn, hostname string) !

  // dial opens an ssl connection on hostname:port
  pub fn (s SSLConn) dial(hostname string, port int) !

  // negotiated_alpn returns the ALPN protocol selected during the TLS
  // handshake (e.g. 'h2' or 'http/1.1'), or an empty string if no protocol
  // was negotiated.
  pub fn (s SSLConn) negotiated_alpn() string

  // peer_addr retrieves the ip address and port number used by the peer
  pub fn (s SSLConn) peer_addr() !net.Addr

  // read reads data from the ssl connection into `buffer`
  pub fn (s SSLConn) read(mut buffer []u8) !int

  // read_timeout returns the current SSL read timeout.
  pub fn (s SSLConn) read_timeout() time.Duration

  // set_read_deadline sets an absolute deadline for subsequent reads.
  pub fn (s SSLConn) set_read_deadline(deadline time.Time)

  // set_read_timeout sets the SSL read timeout for subsequent operations.
  pub fn (s SSLConn) set_read_timeout(timeout time.Duration)

  // shutdown releases the TLS context and any owned socket, including before a connection opens.
  pub fn (s SSLConn) shutdown() !

  // socket_read_into_ptr reads `len` bytes into `buf`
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

  // accept accepts a new connection and returns an SSLConn of the connected client.
  pub fn (s SSLListener) accept() !&SSLConn

  // accept_raw_with_timeout waits up to `accept_timeout` for a new client, accepts
  // the raw TCP connection and sets up its (non-blocking) SSL context, but does NOT
  // perform the TLS handshake. The returned conn is non-blocking with a non-blocking
  // bio; the caller must run conn.complete_handshake to finish negotiation. This lets
  // the threaded server accept on one thread and handshake on a worker thread.
  pub fn (s SSLListener) accept_raw_with_timeout(accept_timeout time.Duration) !&SSLConn

  // accept_with_timeout waits up to `timeout` for a new client before accepting it.
  pub fn (s SSLListener) accept_with_timeout(timeout time.Duration) !&SSLConn

  // accept_with_timeouts waits up to `accept_timeout` for a new client, then
  // waits up to `handshake_timeout` for the TLS server handshake to complete.
  pub fn (s SSLListener) accept_with_timeouts(accept_timeout time.Duration, handshake_timeout time.Duration) !&SSLConn

  // finish the listener and clean up resources
  pub fn (s SSLListener) shutdown() !

  // build_certificate_chain parses a list of DER-encoded certificates
  // (leaf-first, as TLS 1.3's Certificate message orders them — RFC 8446
  // §4.4.2: "The sender's certificate MUST come in the first
  // CertificateEntry in the list") into one mbedTLS certificate chain,
  // entirely standalone: no mbedtls_ssl_context is constructed or needed
  // (confirmed safe in x509_standalone_test.v). This is the call shape
  // net.quic needs — QUIC carries the TLS 1.3 handshake over its own CRYPTO
  // frames, bypassing mbedTLS's own SSL/record-layer state machine (and
  // therefore the net.mbedtls.SSLConn-mediated path net.http's TLS clients
  // use) entirely.
  //
  // The caller owns the returned chain and MUST call free_certificate_chain
  // when done — mbedtls_x509_crt holds C-heap-allocated internal buffers
  // with no GC visibility.
  //
  // DER bytes, NOT PEM: unlike this module's PEM-string helpers elsewhere
  // (new_sslcerts_in_memory et al.), each `der_certs` entry is passed to
  // mbedtls_x509_crt_parse with its EXACT length, no NUL-terminator byte
  // appended. Confirmed against mbedTLS's own source (x509_crt.c): the
  // PEM-vs-DER format sniff only checks buf[buflen-1]=='\0' combined with a
  // "-----BEGIN CERTIFICATE-----" substring match; appending a NUL byte a
  // real DER buffer doesn't have would be an out-of-bounds read one byte
  // past a V []u8 slice's allocation, not just a harmless extra byte.
  //
  // This exact-length requirement is verified by SOURCE INSPECTION only, not
  // by a passing test: empirically, mbedTLS's DER parser tolerates a
  // too-long declared buflen for well-formed input (its ASN.1 SEQUENCE
  // length is self-describing, so it simply stops reading where the
  // structure says to) — passing der.len+1 here still passes every test in
  // this file, because the extra out-of-bounds byte is real undefined
  // behavior (adjacent-heap-memory dependent, not a guaranteed crash or
  // parse failure) rather than something a functional test can observe.
  // Trust the source-level reasoning above, not test results, for this one.
  // Also confirmed mbedtls_x509_crt_parse_der always copies the buffer
  // (own_buffer=1) rather than retaining a pointer into it, so the parsed
  // chain has no dangling reference back into `der_certs` once this
  // function returns.
  //
  // Repeated calls append, they don't overwrite: mbedtls_x509_crt_parse_der
  // _internal walks to the existing tail (while crt->version != 0 &&
  // crt->next != NULL) and allocates+links a new node there before parsing
  // into it, so calling this in a loop on the same `chain` correctly builds
  // a multi-certificate chain rather than clobbering earlier entries. This
  // is source-verified (x509_crt.c), not test-verified — every test using
  // this function so far passes only a single certificate (this codebase
  // has one real test cert fixture available); a genuine 2+-certificate
  // functional test needs a second cert and is deliberately deferred, not
  // silently skipped.
  pub fn build_certificate_chain(der_certs [][]u8) !&C.mbedtls_x509_crt

  // check_server_cert_usage verifies `chain`'s LEAF certificate is actually
  // usable as a TLS server signing key: its keyUsage extension (if present)
  // permits digitalSignature, and its extendedKeyUsage extension (if
  // present) permits serverAuth. mbedtls_x509_crt_verify (verify_certificate_chain
  // above) only checks chain-of-trust and hostname/SAN -- a real TLS
  // handshake separately enforces this via mbedtls_ssl_check_cert_usage,
  // which this standalone (never-constructs-an-SSL-context) call path has no
  // equivalent for otherwise. Without this, a certificate that chains to a
  // trusted CA and matches the hostname, but was issued restricted to a
  // DIFFERENT purpose (e.g. clientAuth-only EKU, or a KeyUsage lacking
  // digitalSignature), would still be accepted as a QUIC/TLS 1.3 server
  // certificate (Codex P1, vlang/v#27680 pullrequestreview-4783410111).
  // `chain` must be the HEAD node of a chain built by build_certificate_chain
  // (the leaf), same precondition as get_leaf_public_key.
  pub fn check_server_cert_usage(chain &C.mbedtls_x509_crt) !

  // free_certificate_chain releases a chain returned by
  // build_certificate_chain. Like every other mbedTLS resource in this
  // module, calling it twice on the same chain is a double-free — callers
  // own exactly one matching free_certificate_chain call per
  // build_certificate_chain call.
  pub fn free_certificate_chain(chain &C.mbedtls_x509_crt)

  // get_leaf_public_key returns the public key of `chain`'s HEAD certificate
  // -- the "leaf"/end-entity certificate. build_certificate_chain always
  // parses the sender's own certificate first (RFC 8446 §4.4.2's own wire
  // order: "The sender's certificate MUST come in the first CertificateEntry
  // in the list"), and mbedtls_x509_crt_parse's chain-append walks forward
  // from that head node to link subsequent certificates -- so `chain` itself,
  // unwalked, already points at the leaf. The returned pointer's lifetime is
  // tied to `chain`: do not call this after free_certificate_chain.
  pub fn get_leaf_public_key(chain &C.mbedtls_x509_crt) &C.mbedtls_pk_context

  // new_ssl_conn returns a new SSLConn with the given config.
  pub fn new_ssl_conn(config SSLConnectConfig) !&SSLConn

  // new_ssl_listener creates a new SSLListener binding to `saddr`.
  pub fn new_ssl_listener(saddr string, config SSLConnectConfig, options SSLListenerOptions) !&SSLListener

  // new_sslcerts initializes and returns a pair of SSL certificates and key
  pub fn new_sslcerts() &SSLCerts

  // new_sslcerts_from_file creates a new pair of SSL certificates, given their paths on the filesystem.
  pub fn new_sslcerts_from_file(verify string, cert string, cert_key string) !&SSLCerts

  // new_sslcerts_in_memory creates a pair of SSL certificates, given their contents (not paths).
  pub fn new_sslcerts_in_memory(verify string, cert string, cert_key string) !&SSLCerts

  // public_key_curve_is_secp256r1 reports whether `pk` is an EC key on the
  // secp256r1 (P-256, aka prime256v1/NIST P-256) curve specifically --
  // distinct from merely being *an* EC key, which mbedtls_pk_verify_ext alone
  // confirms. A TLS 1.3 SignatureScheme like ecdsa_secp256r1_sha256 names one
  // exact curve (RFC 8446 §4.2.3); a certificate whose EC key is actually
  // P-384/P-521/any other curve must not be accepted under that scheme name,
  // even though the signature math itself would verify correctly for a
  // genuine signature made with that OTHER curve's key (this isn't a broken-
  // crypto scenario, it's a protocol-identity mismatch between the claimed
  // scheme and the actual key).
  pub fn public_key_curve_is_secp256r1(pk &C.mbedtls_pk_context) bool

  // verify_certificate_chain validates `chain` (from build_certificate_chain)
  // against `ca_bundle_pem`, one or more trusted CA certificates concatenated
  // in PEM format, AND that `hostname` matches the leaf certificate's
  // SAN/CN. This mirrors SSLConnectConfig.verify's existing contract in this
  // same module: the caller supplies the trust anchor explicitly — there is
  // no OS trust-store lookup anywhere in this codebase today, for any TLS
  // client (HTTP/1.1, HTTP/2, or this QUIC path).
  //
  // `hostname` is passed straight through as mbedtls_x509_crt_verify's `cn`
  // parameter — mbedTLS itself does the SAN/CN matching (DNS names and IP
  // addresses fully supported per its own doc comment), the same mechanism
  // mbedtls_ssl_set_hostname wires into a full SSL handshake's verification,
  // which this standalone call deliberately bypasses. An empty `hostname`
  // is intentionally NOT special-cased into "skip the check" (passing nil to
  // mbedTLS): it is passed through as an empty C string, which cannot match
  // any real certificate's SAN/CN, so a caller that forgets to supply a real
  // hostname fails closed instead of silently disabling verification.
  pub fn verify_certificate_chain(chain &C.mbedtls_x509_crt, ca_bundle_pem string, hostname string) !

  // verify_ecdsa_signature checks an ECDSA signature over `hash` -- a digest
  // the CALLER has already computed using the algorithm `md_alg` names; this
  // function does not hash `hash` itself. `pk` may be an MBEDTLS_PK_ECKEY
  // context (the type produced by parsing an EC certificate, not specifically
  // MBEDTLS_PK_ECDSA) -- confirmed against pk_wrap.c's eckey_can_do(), which
  // explicitly accepts MBEDTLS_PK_ECDSA verification requests against an
  // MBEDTLS_PK_ECKEY-typed key, not assumed from the type names alone.
  pub fn verify_ecdsa_signature(pk &C.mbedtls_pk_context, md_alg MbedtlsMdType, hash []u8, signature []u8) !

  // verify_rsa_pss_signature checks an RSASSA-PSS signature the same way,
  // with the salt length pinned to exactly `hash.len` (not
  // MBEDTLS_RSA_SALT_LEN_ANY) -- RFC 8446 §4.2.3 mandates this for TLS 1.3's
  // rsa_pss_rsae_* schemes ("the length of the Salt MUST equal the length of
  // the digest algorithm"), and this vendored build enforces it rather than
  // silently ignoring it: MBEDTLS_USE_PSA_CRYPTO is disabled (confirmed in
  // mbedtls_config.h, not assumed), so mbedtls_pk_verify_ext's documented
  // "salt length not verified under PSA crypto" caveat does not apply here.
  // The check itself is real, not a no-op: rsa.c's rsa_rsassa_pss_verify_ext
  // rejects a mismatch outright ("if (expected_salt_len !=
  // MBEDTLS_RSA_SALT_LEN_ANY && observed_salt_len != (size_t)
  // expected_salt_len) { ... fail }") whenever a specific length (not
  // MBEDTLS_RSA_SALT_LEN_ANY) is supplied -- confirmed by reading rsa.c, not
  // assumed from the header comment alone. mbedTLS's own TLS 1.3
  // implementation sets expected_salt_len the identical way for the identical
  // reason (ssl_tls13_generic.c: `rsassa_pss_options.expected_salt_len =
  // PSA_HASH_LENGTH(hash_alg)`), so this isn't a novel usage pattern.
  pub fn verify_rsa_pss_signature(pk &C.mbedtls_pk_context, md_alg MbedtlsMdType, hash []u8, signature []u8) !

  // mbedtls_pk_rsassa_pss_options mirrors mbedTLS's own struct (pk.h)
  // field-for-field rather than being kept opaque like mbedtls_x509_crt/
  // mbedtls_pk_context elsewhere in this file: unlike those, it has no
  // MBEDTLS_PRIVATE-wrapped fields and no internal invariants beyond "two
  // plain ints" -- safe to hand-replicate, unlike the cases this module
  // deliberately keeps behind C shims instead (see mbedtls_helpers.h).
  pub struct C {
  }

  // SSLCerts represents a pair of CA and client certificates + key
  pub struct SSLCerts {
  pub:
    // Cacert of `SSLCerts`. Used by `cleanup()`.
    cacert C.mbedtls_x509_crt
    // Client cert of `SSLCerts`. Used by `cleanup()`.
    client_cert C.mbedtls_x509_crt
    // Client key of `SSLCerts`. Used by `cleanup()`.
    client_key C.mbedtls_pk_context
  }

  // SSLConn is a TLS connection. It does not synchronize access to its TLS context.
  // Calls on the same connection must be serialized, including read, write, timeout
  // changes, and close/shutdown. One reader and one writer must not call it concurrently.
  pub struct SSLConn {
  pub:

    // alpn_list is a NUL-terminated C array of pointers to the protocol
    // strings in config.alpn_protocols. mbedtls stores this pointer without
    // copying, so it must outlive the SSL config; it is freed in shutdown().
    alpn_list &&char
    // Certs referenced by `SSLConn`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `shutdown()`.
    certs &SSLCerts
    // Conf of `SSLConn`. Used by `set_read_timeout()` and `shutdown()`.
    conf C.mbedtls_ssl_config
    // Config of `SSLConn`. Returned by `mbedtls.SSLListener.accept()` and `mbedtls.SSLListener.accept_raw_with_timeout()`.
    config SSLConnectConfig
    // Ctr drbg of `SSLConn`. Used by `shutdown()`.
    ctr_drbg C.mbedtls_ctr_drbg_context
    // Duration of `SSLConn`. Used by `set_read_timeout()` and `socket_read_into_ptr()`.
    duration time.Duration
    // Entropy of `SSLConn`. Used by `shutdown()`.
    entropy C.mbedtls_entropy_context
    // Handle of `SSLConn`. Used by `complete_handshake()` and `shutdown()`.
    handle int
    // IP of `SSLConn`. Returned by `mbedtls.SSLListener.accept()` and `mbedtls.SSLListener.accept_raw_with_timeout()`.
    ip string

    // last_write_sent reports the most recent write_ptr's progress for retry
    // decisions: 0 = provably nothing was sent (safe to replay), or -1 = the
    // count is indeterminate because a failed/retryable write may have already
    // flushed a record to the peer (TLS cannot prove zero). On full success it
    // equals the bytes written.
    last_write_sent int
    // Flag indicating opened for `SSLConn`. Used by `shutdown()` and `connect()`.
    opened bool
    // Flag indicating owns socket for `SSLConn`. Used by `shutdown()` and `dial()`.
    owns_socket bool
    // Read deadline of `SSLConn`. Used by `set_read_deadline()` and `socket_read_into_ptr()`.
    read_deadline time.Time
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Used by `set_read_timeout()` and `socket_read_into_ptr()`.
    read_timeout time.Duration
    // Server fd of `SSLConn`. Used by `complete_handshake()` and `connect()`.
    server_fd C.mbedtls_net_context
    // SSL of `SSLConn`. Used by `complete_handshake()` and `shutdown()`.
    ssl C.mbedtls_ssl_context
  }
  // Options for SSL connect in `net.mbedtls`. Pass to `mbedtls.new_ssl_conn()` and `mbedtls.new_ssl_listener()`.
  pub struct SSLConnectConfig {
  pub:

    // the list of ALPN protocols to advertise, e.g. ['h2', 'http/1.1']; empty means no ALPN extension is sent
    alpn_protocols []string

    // the path to a cert.pem file, containing client certificate(s) for the request
    cert string

    // the path to a key.pem file, containing private keys for the client certificate(s)
    cert_key string
    // Set get certificate when constructing `SSLConnectConfig`. Match the option or use `or { ... }` when the field is absent.
    get_certificate ?fn (mut SSLListener, string) !&SSLCerts

    // if true, verify, cert, and cert_key are read from memory, not from a file
    in_memory_verification bool

    // the SSL client read timeout
    read_timeout time.Duration

    // set this to true, if you want to stop requests, when their certificates are found to be invalid
    validate bool

    // the path to a rootca.pem file, containing trusted CA certificate(s)
    verify string
  }

  // SSLListener listens on a TCP port and accepts connection secured with TLS
  pub struct SSLListener {
  }

  // SSLListenerOptions configures the TCP listener used by an SSLListener.
  pub struct SSLListenerOptions {
  pub:
    // Set family when constructing `SSLListenerOptions`. Defaults to `.unspec`.
    family net.AddrFamily
  }
