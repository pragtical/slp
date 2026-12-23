// Package tls partially implements TLS 1.2, as specified in RFC 5246, and TLS 1.3, as specified in RFC 8446.
package tls // import "crypto/tls"

// An AlertError is a TLS alert.
type AlertError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v AlertError) Error() string

// CipherSuite is a TLS cipher suite. Note that most functions in this package accept and expose cipher suite IDs instead of this type.
type CipherSuite struct{}

  // ID recorded by `CipherSuite`. Access this field on the tls package’s `CipherSuite` value.
  ID uint16

  // Name recorded by `CipherSuite`. Access this field on the tls package’s `CipherSuite` value.
  Name string

  // Supported versions is the list of TLS protocol versions that can negotiate this cipher suite.
  SupportedVersions []uint16

  // Insecure is true if the cipher suite has known security issues due to its primitives, design, or implementation.
  Insecure bool

// CipherSuites returns a list of cipher suites currently implemented by this package, excluding those with security issues, which are returned by [InsecureCipherSuites].
func CipherSuites() []*CipherSuite

// InsecureCipherSuites returns a list of cipher suites currently implemented by this package and which have security issues.
func InsecureCipherSuites() []*CipherSuite

// CipherSuiteName returns the standard name for the passed cipher suite ID (e.g. "TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256"), or a fallback representation of the ID value if the cipher suite is not implemented by this package.
func CipherSuiteName(id uint16) string

// TLS 1.0 - 1.2 cipher suites.
const TLS_RSA_WITH_RC4_128_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_RSA_WITH_3DES_EDE_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_RSA_WITH_AES_128_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_RSA_WITH_AES_256_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_RSA_WITH_AES_128_CBC_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_RSA_WITH_AES_128_GCM_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_RSA_WITH_AES_256_GCM_SHA384 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_RC4_128_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_RC4_128_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_3DES_EDE_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256 uint16

// TLS 1.3 cipher suites.
const TLS_AES_128_GCM_SHA256 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_AES_256_GCM_SHA384 uint16

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_CHACHA20_POLY1305_SHA256 uint16

// TLS_FALLBACK_SCSV isn't a standard cipher suite but an indicator that the client is doing version fallback. See RFC 7507.
const TLS_FALLBACK_SCSV uint16

// Legacy names for the corresponding cipher suites with the correct _SHA256 suffix, retained for backward compatibility.
const TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305

// A list of cipher suite IDs that are, or have been, implemented by this package.
const TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305

// Protocol identifier for TLS 1.0. Compare against `ConnectionState.Version`.
const VersionTLS10

// Protocol identifier for TLS 1.1. Compare against `ConnectionState.Version`.
const VersionTLS11

// Protocol identifier for TLS 1.2. Compare against `ConnectionState.Version`.
const VersionTLS12

// Protocol identifier for TLS 1.3. Compare against `ConnectionState.Version`.
const VersionTLS13

// Deprecated: SSLv3 is cryptographically broken, and is no longer supported by this package. See golang.org/issue/32716.
const VersionSSL30

// VersionName returns the name for the provided TLS version number (e.g. "TLS 1.3"), or a fallback representation of the value if the version is not implemented by this package.
func VersionName(version uint16) string

// CurveID is the type of a TLS identifier for a key exchange mechanism. See https://www.iana.org/assignments/tls-parameters/tls-parameters.xml#tls-parameters-8.
type CurveID struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v CurveID) String() string

// Value `23` of type `CurveID`. Compare against `tls.CurveP256`.
const CurveP256 CurveID

// Value `24` of type `CurveID`. Compare against `tls.CurveP384`.
const CurveP384 CurveID

// Value `25` of type `CurveID`. Compare against `tls.CurveP521`.
const CurveP521 CurveID

// Value `29` of type `CurveID`. Compare against `tls.X25519`.
const X25519 CurveID

// Value `4588` of type `CurveID`. Compare against `tls.X25519MLKEM768`.
const X25519MLKEM768 CurveID

// Value `4587` of type `CurveID`. Compare against `tls.SecP256r1MLKEM768`.
const SecP256r1MLKEM768 CurveID

// Value `4589` of type `CurveID`. Compare against `tls.SecP384r1MLKEM1024`.
const SecP384r1MLKEM1024 CurveID

// Value `514` of type `CurveID`. Compare against `tls.MLKEM1024`.
const MLKEM1024 CurveID

// ConnectionState records basic TLS details about the connection.
type ConnectionState struct{}

  // Version is the TLS version used by the connection (e.g. VersionTLS12).
  Version uint16

  // HandshakeComplete is true if the handshake has concluded.
  HandshakeComplete bool

  // DidResume is true if this connection was successfully resumed from a previous session with a session ticket or similar mechanism.
  DidResume bool

  // CipherSuite is the cipher suite negotiated for the connection (e.g. TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256, TLS_AES_128_GCM_SHA256).
  CipherSuite uint16

  // CurveID is the key exchange mechanism used for the connection. The name refers to elliptic curves for legacy reasons, see [CurveID]. If a legacy RSA key exchange is used, this value is zero.
  CurveID CurveID

  // NegotiatedProtocol is the application protocol negotiated with ALPN.
  NegotiatedProtocol string

  // NegotiatedProtocolIsMutual used to indicate a mutual NPN negotiation.
  NegotiatedProtocolIsMutual bool

  // ServerName is the value of the Server Name Indication extension sent by the client. It's available both on the server and on the client side.
  ServerName string

  // PeerCertificates are the parsed certificates sent by the peer, in the order in which they were sent. The first element is the leaf certificate that the connection is verified against.
  PeerCertificates []*x509.Certificate

  // VerifiedChains is a list of one or more chains where the first element is PeerCertificates[0] and the last element is from Config.RootCAs (on the client side) or Config.ClientCAs (on the server side).
  VerifiedChains [][]*x509.Certificate

  // SignedCertificateTimestamps is a list of SCTs provided by the peer through the TLS handshake for the leaf certificate, if any.
  SignedCertificateTimestamps [][]byte

  // OCSPResponse is a stapled Online Certificate Status Protocol (OCSP) response provided by the peer for the leaf certificate, if any.
  OCSPResponse []byte

  // TLSUnique contains the "tls-unique" channel binding value (see RFC 5929, Section 3). This value will be nil for TLS 1.3 connections and for resumed connections that don't support Extended Master Secret (RFC 7627).
  TLSUnique []byte

  // ECHAccepted indicates if Encrypted Client Hello was offered by the client and accepted by the server. Currently, ECH is supported only on the client side.
  ECHAccepted bool

  // HelloRetryRequest indicates whether we sent a HelloRetryRequest if we are a server, or if we received a HelloRetryRequest if we are a client.
  HelloRetryRequest bool

  // LocalCertificate is the certificate chain presented to the peer, if any, during the handshake. This field is only populated for connections which are not resumed (DidResume is false).
  LocalCertificate [][]byte

  // ExportKeyingMaterial returns length bytes of exported key material in a new slice as defined in RFC 5705. If context is nil, it is not used as part of the seed. If the connection was set to allow renegotiation via Config.Renegotiation, or if the connections supports neither TLS 1.3 nor Extended Master Secret, this function will return an error.
  func (v ConnectionState) ExportKeyingMaterial(label string, context []byte, length int) ([]byte, error)

// ClientAuthType declares the policy the server will follow for TLS Client Authentication.
type ClientAuthType struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ClientAuthType) String() string

// NoClientCert indicates that no client certificate should be requested during the handshake, and if any certificates are sent they will not be verified.
const NoClientCert ClientAuthType

// RequestClientCert indicates that a client certificate should be requested during the handshake, but does not require that the client send any certificates.
const RequestClientCert ClientAuthType

// RequireAnyClientCert indicates that a client certificate should be requested during the handshake, and that at least one certificate is required to be sent by the client, but that certificate is not required to be valid.
const RequireAnyClientCert ClientAuthType

// VerifyClientCertIfGiven indicates that a client certificate should be requested during the handshake, but does not require that the client sends a certificate. If the client does send a certificate it is required to be valid.
const VerifyClientCertIfGiven ClientAuthType

// RequireAndVerifyClientCert indicates that a client certificate should be requested during the handshake, and that at least one valid certificate is required to be sent by the client.
const RequireAndVerifyClientCert ClientAuthType

// ClientSessionCache is a cache of ClientSessionState objects that can be used by a client to resume a TLS session with a given server. ClientSessionCache implementations should expect to be called concurrently from different goroutines. Up to TLS 1.2, only ticket-based resumption is supported, not SessionID-based resumption. In TLS 1.3 they were merged into PSK modes, which are supported via this interface.
type ClientSessionCache struct{}

  // Get searches for a ClientSessionState associated with the given key. On return, ok is true if one was found.
  func (v ClientSessionCache) Get(sessionKey string) (session *ClientSessionState, ok bool)

  // Put adds the ClientSessionState to the cache with the given key. It might get called multiple times in a connection if a TLS 1.3 server provides more than one session ticket. If called with a nil *ClientSessionState, it should remove the cache entry.
  func (v ClientSessionCache) Put(sessionKey string, cs *ClientSessionState)

// SignatureScheme identifies a signature algorithm supported by TLS. See RFC 8446, Section 4.2.3.
type SignatureScheme struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SignatureScheme) String() string

// RSASSA-PKCS1-v1_5 algorithms.
const PKCS1WithSHA256 SignatureScheme

// Value `0x0501` of type `SignatureScheme`. Compare against `tls.PKCS1WithSHA384`.
const PKCS1WithSHA384 SignatureScheme

// Value `0x0601` of type `SignatureScheme`. Compare against `tls.PKCS1WithSHA512`.
const PKCS1WithSHA512 SignatureScheme

// RSASSA-PSS algorithms with public key OID rsaEncryption.
const PSSWithSHA256 SignatureScheme

// Value `0x0805` of type `SignatureScheme`. Compare against `tls.PSSWithSHA384`.
const PSSWithSHA384 SignatureScheme

// Value `0x0806` of type `SignatureScheme`. Compare against `tls.PSSWithSHA512`.
const PSSWithSHA512 SignatureScheme

// ECDSA algorithms. Only constrained to a specific curve in TLS 1.3.
const ECDSAWithP256AndSHA256 SignatureScheme

// Value `0x0503` of type `SignatureScheme`. Compare against `tls.ECDSAWithP384AndSHA384`.
const ECDSAWithP384AndSHA384 SignatureScheme

// Value `0x0603` of type `SignatureScheme`. Compare against `tls.ECDSAWithP521AndSHA512`.
const ECDSAWithP521AndSHA512 SignatureScheme

// EdDSA algorithms.
const Ed25519 SignatureScheme

// ML-DSA algorithms.
const MLDSA44 SignatureScheme

// Value `0x0905` of type `SignatureScheme`. Compare against `tls.MLDSA65`.
const MLDSA65 SignatureScheme

// Value `0x0906` of type `SignatureScheme`. Compare against `tls.MLDSA87`.
const MLDSA87 SignatureScheme

// Legacy signature and hash algorithms for TLS 1.2.
const PKCS1WithSHA1 SignatureScheme

// Value `0x0203` of type `SignatureScheme`. Compare against `tls.ECDSAWithSHA1`.
const ECDSAWithSHA1 SignatureScheme

// ClientHelloInfo contains information from a ClientHello message in order to guide application logic in the GetCertificate and GetConfigForClient callbacks.
type ClientHelloInfo struct{}

  // CipherSuites lists the CipherSuites supported by the client (e.g. TLS_AES_128_GCM_SHA256, TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256).
  CipherSuites []uint16

  // ServerName indicates the name of the server requested by the client in order to support virtual hosting. ServerName is only set if the client is using SNI (see RFC 4366, Section 3.1).
  ServerName string

  // SupportedCurves lists the key exchange mechanisms supported by the client. It was renamed to "supported groups" in TLS 1.3, see RFC 8446, Section 4.2.7 and [CurveID].
  SupportedCurves []CurveID

  // SupportedPoints lists the point formats supported by the client. SupportedPoints is set only if the Supported Point Formats Extension is being used (see RFC 4492, Section 5.1.2).
  SupportedPoints []uint8

  // SignatureSchemes lists the signature and hash schemes that the client is willing to verify. SignatureSchemes is set only if the Signature Algorithms Extension is being used (see RFC 5246, Section 7.4.1.4.1).
  SignatureSchemes []SignatureScheme

  // SupportedProtos lists the application protocols supported by the client. SupportedProtos is set only if the Application-Layer Protocol Negotiation Extension is being used (see RFC 7301, Section 3.1).
  SupportedProtos []string

  // SupportedVersions lists the TLS versions supported by the client. For TLS versions less than 1.3, this is extrapolated from the max version advertised by the client, so values other than the greatest might be rejected if used.
  SupportedVersions []uint16

  // Extensions lists the IDs of the extensions presented by the client in the ClientHello.
  Extensions []uint16

  // Conn is the underlying net.Conn for the connection. Do not read from, or write to, this connection; that will cause the TLS connection to fail.
  Conn net.Conn

  // HelloRetryRequest indicates whether the ClientHello was sent in response to a HelloRetryRequest message.
  HelloRetryRequest bool

  // Context returns the context of the handshake that is in progress. This context is a child of the context passed to HandshakeContext, if any, and is canceled when the handshake concludes.
  func (v ClientHelloInfo) Context() context.Context

  // SupportsCertificate returns nil if the provided certificate is supported by the client that sent the ClientHello. Otherwise, it returns an error describing the reason for the incompatibility.
  func (v ClientHelloInfo) SupportsCertificate(c *Certificate) error

// CertificateRequestInfo contains information from a server's CertificateRequest message, which is used to demand a certificate and proof of control from a client.
type CertificateRequestInfo struct{}

  // AcceptableCAs contains zero or more, DER-encoded, X.501 Distinguished Names. These are the names of root or intermediate CAs that the server wishes the returned certificate to be signed by. An empty slice indicates that the server has no preference.
  AcceptableCAs [][]byte

  // SignatureSchemes lists the signature schemes that the server is willing to verify.
  SignatureSchemes []SignatureScheme

  // Version is the TLS version that was negotiated for this connection.
  Version uint16

  // Context returns the context of the handshake that is in progress. This context is a child of the context passed to HandshakeContext, if any, and is canceled when the handshake concludes.
  func (v CertificateRequestInfo) Context() context.Context

  // SupportsCertificate returns nil if the provided certificate is supported by the server that sent the CertificateRequest. Otherwise, it returns an error describing the reason for the incompatibility.
  func (v CertificateRequestInfo) SupportsCertificate(c *Certificate) error

// RenegotiationSupport enumerates the different levels of support for TLS renegotiation. TLS renegotiation is the act of performing subsequent handshakes on a connection after the first. This significantly complicates the state machine and has been the source of numerous, subtle security issues. Initiating a renegotiation is not supported, but support for accepting renegotiation requests may be enabled.
type RenegotiationSupport struct{}

// RenegotiateNever disables renegotiation.
const RenegotiateNever RenegotiationSupport

// RenegotiateOnceAsClient allows a remote server to request renegotiation once per connection.
const RenegotiateOnceAsClient RenegotiationSupport

// RenegotiateFreelyAsClient allows a remote server to repeatedly request renegotiation.
const RenegotiateFreelyAsClient RenegotiationSupport

// A Config structure is used to configure a TLS client or server. After one has been passed to a TLS function it must not be modified. A Config may be reused; the tls package will also not modify it.
type Config struct{}

  // Rand provides the source of entropy for the connection. If Rand is nil, TLS uses the cryptographic random reader in package crypto/rand. The Reader must be safe for use by multiple goroutines.
  Rand io.Reader

  // Time returns the current time as the number of seconds since the epoch. If Time is nil, TLS uses time.Now.
  Time func() time.Time

  // Certificates contains one or more certificate chains to present to the other side of the connection. The first certificate compatible with the peer's requirements is selected automatically.
  Certificates []Certificate

  // NameToCertificate maps from a certificate name to an element of Certificates. Note that a certificate name can be of the form '*.example.com' and so doesn't have to be a domain name as such.
  NameToCertificate map[string]*Certificate

  // GetCertificate returns a Certificate based on the given ClientHelloInfo. It will only be called if the client supplies SNI information or if Certificates is empty.
  GetCertificate func(*ClientHelloInfo) (*Certificate, error)

  // GetClientCertificate, if not nil, is called when a server requests a certificate from a client. If set, the contents of Certificates will be ignored.
  GetClientCertificate func(*CertificateRequestInfo) (*Certificate, error)

  // GetConfigForClient, if not nil, is called after a ClientHello is received from a client. It may return a non-nil Config in order to change the Config that will be used to handle this connection. If the returned Config is nil, the original Config will be used. The Config returned by this callback may not be subsequently modified.
  GetConfigForClient func(*ClientHelloInfo) (*Config, error)

  // VerifyPeerCertificate, if not nil, is called after normal certificate verification by either a TLS client or server. It receives the raw ASN.1 certificates provided by the peer and also any verified chains that normal processing found. If it returns a non-nil error, the handshake is aborted and that error results.
  VerifyPeerCertificate func(rawCerts [][]byte, verifiedChains [][]*x509.Certificate) error

  // VerifyConnection, if not nil, is called after normal certificate verification and after VerifyPeerCertificate by either a TLS client or server. If it returns a non-nil error, the handshake is aborted and that error results.
  VerifyConnection func(ConnectionState) error

  // RootCAs defines the set of root certificate authorities that clients use when verifying server certificates. If RootCAs is nil, TLS uses the host's root CA set.
  RootCAs *x509.CertPool

  // NextProtos is a list of supported application level protocols, in order of preference. If both peers support ALPN, the selected protocol will be one from this list, and the connection will fail if there is no mutually supported protocol. If NextProtos is empty or the peer doesn't support ALPN, the connection will succeed and ConnectionState.NegotiatedProtocol will be empty.
  NextProtos []string

  // ServerName is used to verify the hostname on the returned certificates unless InsecureSkipVerify is given. It is also included in the client's handshake to support virtual hosting unless it is an IP address.
  ServerName string

  // ClientAuth determines the server's policy for TLS Client Authentication. The default is NoClientCert.
  ClientAuth ClientAuthType

  // ClientCAs defines the set of root certificate authorities that servers use if required to verify a client certificate by the policy in ClientAuth.
  ClientCAs *x509.CertPool

  // InsecureSkipVerify controls whether a client verifies the server's certificate chain and host name. If InsecureSkipVerify is true, crypto/tls accepts any certificate presented by the server and any host name in that certificate. In this mode, TLS is susceptible to machine-in-the-middle attacks unless custom verification is used. This should be used only for testing or in combination with VerifyConnection or VerifyPeerCertificate.
  InsecureSkipVerify bool

  // CipherSuites is a list of enabled TLS 1.0–1.2 cipher suites. The order of the list is ignored. Note that TLS 1.3 ciphersuites are not configurable.
  CipherSuites []uint16

  // PreferServerCipherSuites is a legacy field and has no effect.
  PreferServerCipherSuites bool

  // SessionTicketsDisabled may be set to true to disable session ticket and PSK (resumption) support. Note that on clients, session ticket support is also disabled if ClientSessionCache is nil.
  SessionTicketsDisabled bool

  // SessionTicketKey is used by TLS servers to provide session resumption. See RFC 5077 and the PSK mode of RFC 8446. If zero, it will be filled with random data before the first server handshake.
  SessionTicketKey [32]byte

  // ClientSessionCache is a cache of ClientSessionState entries for TLS session resumption. It is only used by clients.
  ClientSessionCache ClientSessionCache

  // UnwrapSession is called on the server to turn a ticket/identity previously produced by [WrapSession] into a usable session.
  UnwrapSession func(identity []byte, cs ConnectionState) (*SessionState, error)

  // WrapSession is called on the server to produce a session ticket/identity.
  WrapSession func(ConnectionState, *SessionState) ([]byte, error)

  // MinVersion contains the minimum TLS version that is acceptable.
  MinVersion uint16

  // MaxVersion contains the maximum TLS version that is acceptable.
  MaxVersion uint16

  // CurvePreferences contains a set of supported key exchange mechanisms. The name refers to elliptic curves for legacy reasons, see [CurveID]. The order of the list is ignored, and key exchange mechanisms are chosen from this list using an internal preference order. If empty, the default will be used.
  CurvePreferences []CurveID

  // DynamicRecordSizingDisabled disables adaptive sizing of TLS records. When true, the largest possible TLS record size is always used. When false, the size of TLS records may be adjusted in an attempt to improve latency.
  DynamicRecordSizingDisabled bool

  // Renegotiation controls what types of renegotiation are supported. The default, none, is correct for the vast majority of applications.
  Renegotiation RenegotiationSupport

  // KeyLogWriter optionally specifies a destination for TLS master secrets in NSS key log format that can be used to allow external programs such as Wireshark to decrypt TLS connections. See https://datatracker.ietf.org/doc/draft-ietf-tls-keylogfile/. Use of KeyLogWriter compromises security and should only be used for debugging.
  KeyLogWriter io.Writer

  // EncryptedClientHelloConfigList is a serialized ECHConfigList. If provided, clients will attempt to connect to servers using Encrypted Client Hello (ECH) using one of the provided ECHConfigs.
  EncryptedClientHelloConfigList []byte

  // EncryptedClientHelloRejectionVerify, if not nil, is called when ECH is rejected by the remote server, in order to verify the ECH provider certificate in the outer ClientHello. If it returns a non-nil error, the handshake is aborted and that error results.
  EncryptedClientHelloRejectionVerify func(ConnectionState) error

  // GetEncryptedClientHelloKeys, if not nil, is called when by a server when a client attempts ECH.
  GetEncryptedClientHelloKeys func(*ClientHelloInfo) ([]EncryptedClientHelloKey, error)

  // EncryptedClientHelloKeys are the ECH keys to use when a client attempts ECH.
  EncryptedClientHelloKeys []EncryptedClientHelloKey

  // Clone returns a shallow clone of c or nil if c is nil. It is safe to clone a [Config] that is being used concurrently by a TLS client or server.
  func (v Config) Clone() *Config

  // SetSessionTicketKeys updates the session ticket keys for a server.
  func (v Config) SetSessionTicketKeys(keys [][32]byte)

  // BuildNameToCertificate parses c.Certificates and builds c.NameToCertificate from the CommonName and SubjectAlternateName fields of each of the leaf certificates.
  func (v Config) BuildNameToCertificate()

  // EncryptTicket encrypts a ticket with the [Config]'s configured (or default) session ticket keys. It can be used as a [Config.WrapSession] implementation.
  func (v Config) EncryptTicket(cs ConnectionState, ss *SessionState) ([]byte, error)

  // DecryptTicket decrypts a ticket encrypted by [Config.EncryptTicket]. It can be used as a [Config.UnwrapSession] implementation.
  func (v Config) DecryptTicket(identity []byte, cs ConnectionState) (*SessionState, error)

// EncryptedClientHelloKey holds a private key that is associated with a specific ECH config known to a client.
type EncryptedClientHelloKey struct{}

  // Config should be a marshalled ECHConfig associated with PrivateKey. This must match the config provided to clients byte-for-byte. The config must use as KEM one of
  Config []byte

  // PrivateKey should be a marshalled private key, in the format expected by HPKE's DeserializePrivateKey (see RFC 9180), for the KEM used in Config.
  PrivateKey []byte

  // SendAsRetry indicates if Config should be sent as part of the list of retry configs when ECH is requested by the client but rejected by the server.
  SendAsRetry bool

// A Certificate is a chain of one or more certificates, leaf first.
type Certificate struct{}

  // Certificate recorded by `Certificate`. The slice preserves the order of the entries.
  Certificate [][]byte

  // PrivateKey contains the private key corresponding to the public key in Leaf. This must implement [crypto.Signer] with an RSA, ECDSA, Ed25519 (TLS 1.2+), or ML-DSA (TLS 1.3) PublicKey.
  PrivateKey crypto.PrivateKey

  // SupportedSignatureAlgorithms is an optional list restricting what signature algorithms the PrivateKey can be used for.
  SupportedSignatureAlgorithms []SignatureScheme

  // OCSPStaple contains an optional OCSP response which will be served to clients that request it.
  OCSPStaple []byte

  // SignedCertificateTimestamps contains an optional list of Signed Certificate Timestamps which will be served to clients that request it.
  SignedCertificateTimestamps [][]byte

  // Leaf is the parsed form of the leaf certificate, which may be initialized using x509.ParseCertificate to reduce per-handshake processing. If nil, the leaf certificate will be parsed as needed.
  Leaf *x509.Certificate

// NewLRUClientSessionCache returns a [ClientSessionCache] with the given capacity that uses an LRU strategy. If capacity is < 1, a default capacity is used instead.
func NewLRUClientSessionCache(capacity int) ClientSessionCache

// CertificateVerificationError is returned when certificate verification fails during the handshake.
type CertificateVerificationError struct{}

  // UnverifiedCertificates and its contents should not be modified.
  UnverifiedCertificates []*x509.Certificate

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v CertificateVerificationError) Error() string

  // Return the underlying error so `errors.Is` and `errors.As` can traverse the error chain.
  func (v CertificateVerificationError) Unwrap() error

// A Conn represents a secured connection. It implements the net.Conn interface.
type Conn struct{}

  // LocalAddr returns the local network address.
  func (v Conn) LocalAddr() net.Addr

  // RemoteAddr returns the remote network address.
  func (v Conn) RemoteAddr() net.Addr

  // SetDeadline sets the read and write deadlines associated with the connection. A zero value for t means [Conn.Read] and [Conn.Write] will not time out. After a Write has timed out, the TLS state is corrupt and all future writes will return the same error.
  func (v Conn) SetDeadline(t time.Time) error

  // SetReadDeadline sets the read deadline on the underlying connection. A zero value for t means [Conn.Read] will not time out.
  func (v Conn) SetReadDeadline(t time.Time) error

  // SetWriteDeadline sets the write deadline on the underlying connection. A zero value for t means [Conn.Write] will not time out. After a [Conn.Write] has timed out, the TLS state is corrupt and all future writes will return the same error.
  func (v Conn) SetWriteDeadline(t time.Time) error

  // NetConn returns the underlying connection that is wrapped by c. Note that writing to or reading from this connection directly will corrupt the TLS session.
  func (v Conn) NetConn() net.Conn

  // Write writes data to the connection.
  func (v Conn) Write(b []byte) (int, error)

  // Read reads data from the connection.
  func (v Conn) Read(b []byte) (int, error)

  // Close closes the connection.
  func (v Conn) Close() error

  // CloseWrite shuts down the writing side of the connection. It should only be called once the handshake has completed and does not call CloseWrite on the underlying connection. Most callers should just use [Conn.Close].
  func (v Conn) CloseWrite() error

  // Handshake runs the client or server handshake protocol if it has not yet been run.
  func (v Conn) Handshake() error

  // HandshakeContext runs the client or server handshake protocol if it has not yet been run.
  func (v Conn) HandshakeContext(ctx context.Context) error

  // ConnectionState returns basic TLS details about the connection.
  func (v Conn) ConnectionState() ConnectionState

  // OCSPResponse returns the stapled OCSP response from the TLS server, if any. (Only valid for client connections.)
  func (v Conn) OCSPResponse() []byte

  // VerifyHostname checks that the peer certificate chain is valid for connecting to host. If so, it returns nil; if not, it returns an error describing the problem.
  func (v Conn) VerifyHostname(host string) error

// RecordHeaderError is returned when a TLS record header is invalid.
type RecordHeaderError struct{}

  // Msg contains a human readable string that describes the error.
  Msg string

  // RecordHeader contains the five bytes of TLS record header that triggered the error.
  RecordHeader [5]byte

  // Conn provides the underlying net.Conn in the case that a client sent an initial handshake that didn't look like TLS. It is nil if there's already been a handshake or a TLS alert has been written to the connection.
  Conn net.Conn

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v RecordHeaderError) Error() string

// ECHRejectionError is the error type returned when ECH is rejected by a remote server. If the server offered a ECHConfigList to use for retries, the RetryConfigList field will contain this list.
type ECHRejectionError struct{}

  // Retry config list recorded by `ECHRejectionError`. The slice preserves the order of the entries.
  RetryConfigList []byte

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ECHRejectionError) Error() string

// QUICEncryptionLevel represents a QUIC encryption level used to transmit handshake messages.
type QUICEncryptionLevel struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v QUICEncryptionLevel) String() string

// Quic encryption level initial identifier in `crypto/tls`. Refer to it as `tls.QUICEncryptionLevelInitial` in comparisons.
const QUICEncryptionLevelInitial

// Quic encryption level early identifier in `crypto/tls`. Refer to it as `tls.QUICEncryptionLevelEarly` in comparisons.
const QUICEncryptionLevelEarly

// Quic encryption level handshake identifier in `crypto/tls`. Refer to it as `tls.QUICEncryptionLevelHandshake` in comparisons.
const QUICEncryptionLevelHandshake

// Quic encryption level application identifier in `crypto/tls`. Refer to it as `tls.QUICEncryptionLevelApplication` in comparisons.
const QUICEncryptionLevelApplication

// A QUICConn represents a connection which uses a QUIC implementation as the underlying transport as described in RFC 9001.
type QUICConn struct{}

  // Start starts the client or server handshake protocol. It may produce connection events, which may be read with [QUICConn.NextEvent].
  func (v QUICConn) Start(ctx context.Context) error

  // NextEvent returns the next event occurring on the connection. It returns an event with a Kind of [QUICNoEvent] when no events are available.
  func (v QUICConn) NextEvent() QUICEvent

  // Close closes the connection and stops any in-progress handshake.
  func (v QUICConn) Close() error

  // HandleData handles handshake bytes received from the peer. It may produce connection events, which may be read with [QUICConn.NextEvent].
  func (v QUICConn) HandleData(level QUICEncryptionLevel, data []byte) error

  // SendSessionTicket sends a session ticket to the client. It produces connection events, which may be read with [QUICConn.NextEvent]. Currently, it can only be called once.
  func (v QUICConn) SendSessionTicket(opts QUICSessionTicketOptions) error

  // StoreSession stores a session previously received in a QUICStoreSession event in the ClientSessionCache. The application may process additional events or modify the SessionState before storing the session.
  func (v QUICConn) StoreSession(session *SessionState) error

  // ConnectionState returns basic TLS details about the connection.
  func (v QUICConn) ConnectionState() ConnectionState

  // SetTransportParameters sets the transport parameters to send to the peer.
  func (v QUICConn) SetTransportParameters(params []byte)

// A QUICConfig configures a [QUICConn].
type QUICConfig struct{}

  // TLS config recorded by `QUICConfig`. Can be nil when the corresponding information is absent.
  TLSConfig *Config

  // EnableSessionEvents may be set to true to enable the [QUICStoreSession] and [QUICResumeSession] events for client connections. When this event is enabled, sessions are not automatically stored in the client session cache. The application should use [QUICConn.StoreSession] to store sessions.
  EnableSessionEvents bool

  // ClientHelloInfoConn is the net.Conn to use for the ClientHelloInfo.Conn field.
  ClientHelloInfoConn net.Conn

// A QUICEventKind is a type of operation on a QUIC connection.
type QUICEventKind struct{}

// QUICNoEvent indicates that there are no events available.
const QUICNoEvent QUICEventKind

// QUICSetReadSecret and QUICSetWriteSecret provide the read and write secrets for a given encryption level. QUICEvent.Level, QUICEvent.Data, and QUICEvent.Suite are set.
const QUICSetReadSecret QUICEventKind

// Value `2` of type `QUICEventKind`. Compare against `tls.QUICSetWriteSecret`.
const QUICSetWriteSecret QUICEventKind

// QUICWriteData provides data to send to the peer in CRYPTO frames. QUICEvent.Data is set.
const QUICWriteData QUICEventKind

// QUICTransportParameters provides the peer's QUIC transport parameters. QUICEvent.Data is set.
const QUICTransportParameters QUICEventKind

// QUICTransportParametersRequired indicates that the caller must provide QUIC transport parameters to send to the peer. The caller should set the transport parameters with QUICConn.SetTransportParameters and call QUICConn.NextEvent again.
const QUICTransportParametersRequired QUICEventKind

// QUICRejectedEarlyData indicates that the server rejected 0-RTT data even if we offered it. It's returned before QUICEncryptionLevelApplication keys are returned. This event only occurs on client connections.
const QUICRejectedEarlyData QUICEventKind

// QUICHandshakeDone indicates that the TLS handshake has completed.
const QUICHandshakeDone QUICEventKind

// QUICResumeSession indicates that a client is attempting to resume a previous session. [QUICEvent.SessionState] is set.
const QUICResumeSession QUICEventKind

// QUICStoreSession indicates that the server has provided state permitting the client to resume the session. [QUICEvent.SessionState] is set. The application should use [QUICConn.StoreSession] session to store the [SessionState]. The application may modify the [SessionState] before storing it. This event only occurs on client connections.
const QUICStoreSession QUICEventKind

// QUICErrorEvent indicates that a fatal error has occurred. The handshake cannot proceed and the connection must be closed. QUICEvent.Err is set.
const QUICErrorEvent QUICEventKind

// A QUICEvent is an event occurring on a QUIC connection.
type QUICEvent struct{}

  // Kind recorded by `QUICEvent`. Access this field on the tls package’s `QUICEvent` value.
  Kind QUICEventKind

  // Set for QUICSetReadSecret, QUICSetWriteSecret, and QUICWriteData.
  Level QUICEncryptionLevel

  // Set for QUICTransportParameters, QUICSetReadSecret, QUICSetWriteSecret, and QUICWriteData. The contents are owned by crypto/tls, and are valid until the next NextEvent call.
  Data []byte

  // Set for QUICSetReadSecret and QUICSetWriteSecret.
  Suite uint16

  // Set for QUICResumeSession and QUICStoreSession.
  SessionState *SessionState

  // Set for QUICErrorEvent. The error will wrap AlertError.
  Err error

// QUICClient returns a new TLS client side connection using QUICTransport as the underlying transport. The config cannot be nil.
func QUICClient(config *QUICConfig) *QUICConn

// QUICServer returns a new TLS server side connection using QUICTransport as the underlying transport. The config cannot be nil.
func QUICServer(config *QUICConfig) *QUICConn

// Quic session ticket options representation used by `crypto/tls`. Pass to `tls.QUICConn.SendSessionTicket()`.
type QUICSessionTicketOptions struct{}

  // EarlyData specifies whether the ticket may be used for 0-RTT.
  EarlyData bool

  // Extra recorded by `QUICSessionTicketOptions`. The slice preserves the order of the entries.
  Extra [][]byte

// A SessionState is a resumable session.
type SessionState struct{}

  // Extra is ignored by crypto/tls, but is encoded by [SessionState.Bytes] and parsed by [ParseSessionState].
  Extra [][]byte

  // EarlyData indicates whether the ticket can be used for 0-RTT in a QUIC connection. The application may set this to false if it is true to decline to offer 0-RTT even if supported.
  EarlyData bool

  // Bytes encodes the session, including any private fields, so that it can be parsed by [ParseSessionState]. The encoding contains secret values critical to the security of future and possibly past sessions.
  func (v SessionState) Bytes() ([]byte, error)

// ParseSessionState parses a [SessionState] encoded by [SessionState.Bytes].
func ParseSessionState(data []byte) (*SessionState, error)

// ClientSessionState contains the state needed by a client to resume a previous TLS session.
type ClientSessionState struct{}

  // ResumptionState returns the session ticket sent by the server (also known as the session's identity) and the state necessary to resume this session.
  func (v ClientSessionState) ResumptionState() (ticket []byte, state *SessionState, err error)

// NewResumptionState returns a state value that can be returned by [ClientSessionCache.Get] to resume a previous session.
func NewResumptionState(ticket []byte, state *SessionState) (*ClientSessionState, error)

// Server returns a new TLS server side connection using conn as the underlying transport. The configuration config must be non-nil and must include at least one certificate or else set GetCertificate.
func Server(conn net.Conn, config *Config) *Conn

// Client returns a new TLS client side connection using conn as the underlying transport. The config cannot be nil: users must set either ServerName or InsecureSkipVerify in the config.
func Client(conn net.Conn, config *Config) *Conn

// NewListener creates a Listener which accepts connections from an inner Listener and wraps each connection with [Server]. The configuration config must be non-nil and must include at least one certificate or else set GetCertificate.
func NewListener(inner net.Listener, config *Config) net.Listener

// Listen creates a TLS listener accepting connections on the given network address using net.Listen. The configuration config must be non-nil and must include at least one certificate or else set GetCertificate.
func Listen(network, laddr string, config *Config) (net.Listener, error)

// DialWithDialer connects to the given network address using dialer.Dial and then initiates a TLS handshake, returning the resulting TLS connection. Any timeout or deadline given in the dialer apply to connection and TLS handshake as a whole.
func DialWithDialer(dialer *net.Dialer, network, addr string, config *Config) (*Conn, error)

// Dial connects to the given network address using net.Dial and then initiates a TLS handshake, returning the resulting TLS connection. Dial interprets a nil configuration as equivalent to the zero configuration; see the documentation of Config for the defaults.
func Dial(network, addr string, config *Config) (*Conn, error)

// Dialer dials TLS connections given a configuration and a Dialer for the underlying connection.
type Dialer struct{}

  // NetDialer is the optional dialer to use for the TLS connections' underlying TCP connections. A nil NetDialer is equivalent to the net.Dialer zero value.
  NetDialer *net.Dialer

  // Config is the TLS configuration to use for new connections. A nil configuration is equivalent to the zero configuration; see the documentation of Config for the defaults.
  Config *Config

  // Dial connects to the given network address and initiates a TLS handshake, returning the resulting TLS connection.
  func (v Dialer) Dial(network, addr string) (net.Conn, error)

  // DialContext connects to the given network address and initiates a TLS handshake, returning the resulting TLS connection.
  func (v Dialer) DialContext(ctx context.Context, network, addr string) (net.Conn, error)

// LoadX509KeyPair reads and parses a public/private key pair from a pair of files. The files must contain PEM encoded data. The certificate file may contain intermediate certificates following the leaf certificate to form a certificate chain. On successful return, Certificate.Leaf will be populated.
func LoadX509KeyPair(certFile, keyFile string) (Certificate, error)

// X509KeyPair parses a public/private key pair from a pair of PEM encoded data. On successful return, Certificate.Leaf will be populated.
func X509KeyPair(certPEMBlock, keyPEMBlock []byte) (Certificate, error)
