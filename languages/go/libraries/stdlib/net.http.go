// Package http provides HTTP client and server implementations.
package http // import "net/http"

// A Client is an HTTP client. Its zero value ([DefaultClient]) is a usable client that uses [DefaultTransport].
type Client struct{}

  // Transport specifies the mechanism by which individual HTTP requests are made. If nil, DefaultTransport is used.
  Transport RoundTripper

  // CheckRedirect specifies the policy for handling redirects. If CheckRedirect is not nil, the client calls it before following an HTTP redirect. The arguments req and via are the upcoming request and the requests made already, oldest first. If CheckRedirect returns an error, the Client's Get method returns both the previous Response (with its Body closed) and CheckRedirect's error (wrapped in a url.Error) instead of issuing the Request req. As a special case, if CheckRedirect returns ErrUseLastResponse, then the most recent response is returned with its body unclosed, along with a nil error.
  CheckRedirect func(req *Request, via []*Request) error

  // Jar specifies the cookie jar.
  Jar CookieJar

  // Timeout specifies a time limit for requests made by this Client. The timeout includes connection time, any redirects, and reading the response body. The timer remains running after Get, Head, Post, or Do return and will interrupt reading of the Response.Body.
  Timeout time.Duration

  // Get issues a GET to the specified URL. If the response is one of the following redirect codes, Get follows the redirect after calling the [Client.CheckRedirect] function:
  func (v Client) Get(url string) (resp *Response, err error)

  // Do sends an HTTP request and returns an HTTP response, following policy (such as redirects, cookies, auth) as configured on the client.
  func (v Client) Do(req *Request) (*Response, error)

  // Post issues a POST to the specified URL.
  func (v Client) Post(url, contentType string, body io.Reader) (resp *Response, err error)

  // PostForm issues a POST to the specified URL, with data's keys and values URL-encoded as the request body.
  func (v Client) PostForm(url string, data url.Values) (resp *Response, err error)

  // Head issues a HEAD to the specified URL. If the response is one of the following redirect codes, Head follows the redirect after calling the [Client.CheckRedirect] function:
  func (v Client) Head(url string) (resp *Response, err error)

  // CloseIdleConnections closes any connections on its [Transport] which were previously connected from previous requests but are now sitting idle in a "keep-alive" state. It does not interrupt any connections currently in use.
  func (v Client) CloseIdleConnections()

// DefaultClient is the default [Client] and is used by [Get], [Head], and [Post].
var DefaultClient

// RoundTripper is an interface representing the ability to execute a single HTTP transaction, obtaining the [Response] for a given [Request].
type RoundTripper struct{}

  // RoundTrip executes a single HTTP transaction, returning a Response for the provided Request.
  func (v RoundTripper) RoundTrip(*Request) (*Response, error)

// ErrSchemeMismatch is returned when a server returns an HTTP response to an HTTPS client.
var ErrSchemeMismatch

// Get issues a GET to the specified URL. If the response is one of the following redirect codes, Get follows the redirect, up to a maximum of 10 redirects:
func Get(url string) (resp *Response, err error)

// ErrUseLastResponse can be returned by Client.CheckRedirect hooks to control how redirects are processed. If returned, the next request is not sent and the most recent response is returned with its body unclosed.
var ErrUseLastResponse

// Post issues a POST to the specified URL.
func Post(url, contentType string, body io.Reader) (resp *Response, err error)

// PostForm issues a POST to the specified URL, with data's keys and values URL-encoded as the request body.
func PostForm(url string, data url.Values) (resp *Response, err error)

// Head issues a HEAD to the specified URL. If the response is one of the following redirect codes, Head follows the redirect, up to a maximum of 10 redirects:
func Head(url string) (resp *Response, err error)

// A ClientConn is a client connection to an HTTP server.
type ClientConn struct{}

  // Close closes the connection. Outstanding RoundTrip calls are interrupted.
  func (v ClientConn) Close() error

  // Err reports any fatal connection errors. It returns nil if the connection is usable. If it returns non-nil, the connection can no longer be used.
  func (v ClientConn) Err() error

  // RoundTrip implements the [RoundTripper] interface.
  func (v ClientConn) RoundTrip(req *Request) (*Response, error)

  // Available reports the number of requests that may be sent to the connection without blocking. It returns 0 if the connection is closed.
  func (v ClientConn) Available() int

  // InFlight reports the number of requests in flight, including reserved requests. It returns 0 if the connection is closed.
  func (v ClientConn) InFlight() int

  // Reserve reserves a concurrency slot on the connection. If Reserve returns nil, one additional RoundTrip call may be made without waiting for an existing request to complete.
  func (v ClientConn) Reserve() error

  // Release releases an unused concurrency slot reserved by Reserve. If there are no reserved concurrency slots, it has no effect.
  func (v ClientConn) Release()

  // SetStateHook arranges for f to be called when the state of the connection changes. At most one call to f is made at a time. If the connection's state has changed since it was created, f is called immediately in a separate goroutine. f may be called synchronously from RoundTrip or Response.Body.Close.
  func (v ClientConn) SetStateHook(f func(*ClientConn))

// Transport is an implementation of [RoundTripper] that supports HTTP, HTTPS, and HTTP proxies (for either HTTP or HTTPS with CONNECT).
type Transport struct{}

  // NewClientConn creates a new client connection to the given address.
  func (v Transport) NewClientConn(ctx context.Context, scheme, address string) (*ClientConn, error)

  // RoundTrip implements the [RoundTripper] interface.
  func (v Transport) RoundTrip(req *Request) (*Response, error)

  // Proxy specifies a function to return a proxy for a given Request. If the function returns a non-nil error, the request is aborted with the provided error.
  Proxy func(*Request) (*url.URL, error)

  // OnProxyConnectResponse is called when the Transport gets an HTTP response from a proxy for a CONNECT request. It's called before the check for a 200 OK response. If it returns an error, the request fails with that error.
  OnProxyConnectResponse func(ctx context.Context, proxyURL *url.URL, connectReq *Request, connectRes *Response) error

  // DialContext specifies the dial function for creating unencrypted TCP connections. If DialContext is nil (and the deprecated Dial below is also nil), then the transport dials using package net.
  DialContext func(ctx context.Context, network, addr string) (net.Conn, error)

  // Dial specifies the dial function for creating unencrypted TCP connections.
  Dial func(network, addr string) (net.Conn, error)

  // DialTLSContext specifies an optional dial function for creating TLS connections for non-proxied HTTPS requests.
  DialTLSContext func(ctx context.Context, network, addr string) (net.Conn, error)

  // DialTLS specifies an optional dial function for creating TLS connections for non-proxied HTTPS requests.
  DialTLS func(network, addr string) (net.Conn, error)

  // TLSClientConfig specifies the TLS configuration to use with tls.Client. If nil, the default configuration is used. If non-nil, HTTP/2 support may not be enabled by default.
  TLSClientConfig *tls.Config

  // TLSHandshakeTimeout specifies the maximum amount of time to wait for a TLS handshake. Zero means no timeout.
  TLSHandshakeTimeout time.Duration

  // DisableKeepAlives, if true, disables HTTP keep-alives and will only use the connection to the server for a single HTTP request.
  DisableKeepAlives bool

  // DisableCompression, if true, prevents the Transport from requesting compression with an "Accept-Encoding: gzip" request header when the Request contains no existing Accept-Encoding value. If the Transport requests gzip on its own and gets a gzipped response, it's transparently decoded in the Response.Body. However, if the user explicitly requested gzip it is not automatically uncompressed.
  DisableCompression bool

  // MaxIdleConns controls the maximum number of idle (keep-alive) connections across all hosts. Zero means no limit.
  MaxIdleConns int

  // MaxIdleConnsPerHost, if non-zero, controls the maximum idle (keep-alive) connections to keep per-host. If zero, DefaultMaxIdleConnsPerHost is used.
  MaxIdleConnsPerHost int

  // MaxConnsPerHost optionally limits the total number of connections per host, including connections in the dialing, active, and idle states. On limit violation, dials will block.
  MaxConnsPerHost int

  // IdleConnTimeout is the maximum amount of time an idle (keep-alive) connection will remain idle before closing itself. Zero means no limit.
  IdleConnTimeout time.Duration

  // ResponseHeaderTimeout, if non-zero, specifies the amount of time to wait for a server's response headers after fully writing the request (including its body, if any). This time does not include the time to read the response body.
  ResponseHeaderTimeout time.Duration

  // ExpectContinueTimeout, if non-zero, specifies the amount of time to wait for a server's first response headers after fully writing the request headers if the request has an "Expect: 100-continue" header. Zero means no timeout and causes the body to be sent immediately, without waiting for the server to approve. This time does not include the time to send the request header.
  ExpectContinueTimeout time.Duration

  // TLSNextProto specifies how the Transport switches to an alternate protocol (such as HTTP/2) after a TLS ALPN protocol negotiation. If Transport dials a TLS connection with a non-empty protocol name and TLSNextProto contains a map entry for that key (such as "h2"), then the func is called with the request's authority (such as "example.com" or "example.com:1234") and the TLS connection. The function must return a RoundTripper that then handles the request. If TLSNextProto is not nil, HTTP/2 support is not enabled automatically.
  TLSNextProto map[string]func(authority string, c *tls.Conn) RoundTripper

  // ProxyConnectHeader optionally specifies headers to send to proxies during CONNECT requests. To set the header dynamically, see GetProxyConnectHeader.
  ProxyConnectHeader Header

  // GetProxyConnectHeader optionally specifies a func to return headers to send to proxyURL during a CONNECT request to the ip:port target. If it returns an error, the Transport's RoundTrip fails with that error. It can return (nil, nil) to not add headers. If GetProxyConnectHeader is non-nil, ProxyConnectHeader is ignored.
  GetProxyConnectHeader func(ctx context.Context, proxyURL *url.URL, target string) (Header, error)

  // MaxResponseHeaderBytes specifies a limit on how many response bytes are allowed in the server's response header.
  MaxResponseHeaderBytes int64

  // WriteBufferSize specifies the size of the write buffer used when writing to the transport. If zero, a default (currently 4KB) is used.
  WriteBufferSize int

  // ReadBufferSize specifies the size of the read buffer used when reading from the transport. If zero, a default (currently 4KB) is used.
  ReadBufferSize int

  // ForceAttemptHTTP2 controls whether HTTP/2 is enabled when a non-zero Dial, DialTLS, or DialContext func or TLSClientConfig is provided. By default, use of any those fields conservatively disables HTTP/2. To use a custom dialer or TLS config and still attempt HTTP/2 upgrades, set this to true.
  ForceAttemptHTTP2 bool

  // HTTP2 configures HTTP/2 connections.
  HTTP2 *HTTP2Config

  // Protocols is the set of protocols supported by the transport.
  Protocols *Protocols

  // Clone returns a deep copy of t's exported fields.
  func (v Transport) Clone() *Transport

  // RegisterProtocol registers a new protocol with scheme. The [Transport] will pass requests using the given scheme to rt. It is rt's responsibility to simulate HTTP request semantics.
  func (v Transport) RegisterProtocol(scheme string, rt RoundTripper)

  // CloseIdleConnections closes any connections which were previously connected from previous requests but are now sitting idle in a "keep-alive" state. It does not interrupt any connections currently in use.
  func (v Transport) CloseIdleConnections()

  // CancelRequest cancels an in-flight request by closing its connection. CancelRequest should only be called after [Transport.RoundTrip] has returned.
  func (v Transport) CancelRequest(req *Request)

// A Cookie represents an HTTP cookie as sent in the Set-Cookie header of an HTTP response or the Cookie header of an HTTP request.
type Cookie struct{}

  // Name recorded by `Cookie`. Access this field on the http package’s `Cookie` value.
  Name string

  // Value recorded by `Cookie`. Access this field on the http package’s `Cookie` value.
  Value string

  // indicates whether the Value was originally quoted
  Quoted bool

  // optional
  Path string

  // optional
  Domain string

  // optional
  Expires time.Time

  // for reading cookies only
  RawExpires string

  // MaxAge=0 means no 'Max-Age' attribute specified. MaxAge<0 means delete cookie now, equivalently 'Max-Age: 0' MaxAge>0 means Max-Age attribute present and given in seconds
  MaxAge int

  // Secure recorded by `Cookie`. Access this field on the http package’s `Cookie` value.
  Secure bool

  // HTTP only recorded by `Cookie`. Access this field on the http package’s `Cookie` value.
  HttpOnly bool

  // Same site recorded by `Cookie`. Access this field on the http package’s `Cookie` value.
  SameSite SameSite

  // Partitioned recorded by `Cookie`. Access this field on the http package’s `Cookie` value.
  Partitioned bool

  // Raw recorded by `Cookie`. Access this field on the http package’s `Cookie` value.
  Raw string

  // Raw text of unparsed attribute-value pairs
  Unparsed []string

  // String returns the serialization of the cookie for use in a [Cookie] header (if only Name and Value are set) or a Set-Cookie response header (if other fields are set). If c is nil or c.Name is invalid, the empty string is returned.
  func (v Cookie) String() string

  // Valid reports whether the cookie is valid.
  func (v Cookie) Valid() error

// SameSite allows a server to define a cookie attribute making it impossible for the browser to send this cookie along with cross-site requests. The main goal is to mitigate the risk of cross-origin information leakage, and provide some protection against cross-site request forgery attacks.
type SameSite struct{}

// Value `0 + 1` of type `SameSite`. Compare against `http.SameSiteDefaultMode`.
const SameSiteDefaultMode SameSite

// Value `1 + 1` of type `SameSite`. Compare against `http.SameSiteLaxMode`.
const SameSiteLaxMode SameSite

// Value `2 + 1` of type `SameSite`. Compare against `http.SameSiteStrictMode`.
const SameSiteStrictMode SameSite

// Value `3 + 1` of type `SameSite`. Compare against `http.SameSiteNoneMode`.
const SameSiteNoneMode SameSite

// ParseCookie parses a Cookie header value and returns all the cookies which were set in it. Since the same cookie name can appear multiple times the returned Values can contain more than one value for a given key.
func ParseCookie(line string) ([]*Cookie, error)

// ParseSetCookie parses a Set-Cookie header value and returns a cookie. It returns an error on syntax error.
func ParseSetCookie(line string) (*Cookie, error)

// SetCookie adds a Set-Cookie header to the provided [ResponseWriter]'s headers. The provided cookie must have a valid Name. Invalid cookies may be silently dropped.
func SetCookie(w ResponseWriter, cookie *Cookie)

// CrossOriginProtection implements protections against [Cross-Site Request Forgery (CSRF)] by rejecting non-safe cross-origin browser requests.
type CrossOriginProtection struct{}

  // AddTrustedOrigin allows all requests with an [Origin] header which exactly matches the given value.
  func (v CrossOriginProtection) AddTrustedOrigin(origin string) error

  // AddInsecureBypassPattern permits all requests that match the given pattern.
  func (v CrossOriginProtection) AddInsecureBypassPattern(pattern string)

  // SetDenyHandler sets a handler to invoke when a request is rejected. The default error handler responds with a 403 Forbidden status.
  func (v CrossOriginProtection) SetDenyHandler(h Handler)

  // Check applies cross-origin checks to a request. It returns an error if the request should be rejected.
  func (v CrossOriginProtection) Check(req *Request) error

  // Handler returns a handler that applies cross-origin checks before invoking the handler h.
  func (v CrossOriginProtection) Handler(h Handler) Handler

// NewCrossOriginProtection returns a new [CrossOriginProtection] value.
func NewCrossOriginProtection() *CrossOriginProtection

// NewFileTransport returns a new [RoundTripper], serving the provided [FileSystem]. The returned RoundTripper ignores the URL host in its incoming requests, as well as most other properties of the request.
func NewFileTransport(fs FileSystem) RoundTripper

// NewFileTransportFS returns a new [RoundTripper], serving the provided file system fsys. The returned RoundTripper ignores the URL host in its incoming requests, as well as most other properties of the request. The files provided by fsys must implement [io.Seeker].
func NewFileTransportFS(fsys fs.FS) RoundTripper

// A Dir implements [FileSystem] using the native file system restricted to a specific directory tree.
type Dir struct{}

  // Open implements [FileSystem] using [os.Open], opening files for reading rooted and relative to the directory d.
  func (v Dir) Open(name string) (File, error)

// A FileSystem implements access to a collection of named files. The elements in a file path are separated by slash ('/', U+002F) characters, regardless of host operating system convention. See the [FileServer] function to convert a FileSystem to a [Handler].
type FileSystem struct{}

  // Open for `FileSystem`. Check the returned error before using the result.
  func (v FileSystem) Open(name string) (File, error)

// A File is returned by a [FileSystem]'s Open method and can be served by the [FileServer] implementation.
type File struct{}

  // Readdir for `File`. Check the returned error before using the result.
  func (v File) Readdir(count int) ([]fs.FileInfo, error)

  // Stat for `File`. Check the returned error before using the result.
  func (v File) Stat() (fs.FileInfo, error)

// ServeContent replies to the request using the content in the provided ReadSeeker. The main benefit of ServeContent over [io.Copy] is that it handles Range requests properly, sets the MIME type, and handles If-Match, If-Unmodified-Since, If-None-Match, If-Modified-Since, and If-Range requests.
func ServeContent(w ResponseWriter, req *Request, name string, modtime time.Time, content io.ReadSeeker)

// ServeFile replies to the request with the contents of the named file or directory.
func ServeFile(w ResponseWriter, r *Request, name string)

// ServeFileFS replies to the request with the contents of the named file or directory from the file system fsys. The files provided by fsys must implement [io.Seeker].
func ServeFileFS(w ResponseWriter, r *Request, fsys fs.FS, name string)

// FS converts fsys to a [FileSystem] implementation, for use with [FileServer] and [NewFileTransport]. The files provided by fsys must implement [io.Seeker].
func FS(fsys fs.FS) FileSystem

// FileServer returns a handler that serves HTTP requests with the contents of the file system rooted at root.
func FileServer(root FileSystem) Handler

// FileServerFS returns a handler that serves HTTP requests with the contents of the file system fsys. The files provided by fsys must implement [io.Seeker].
func FileServerFS(root fs.FS) Handler

// A Header represents the key-value pairs in an HTTP header.
type Header struct{}

  // Add adds the key, value pair to the header. It appends to any existing values associated with key. The key is case insensitive; it is canonicalized by [CanonicalHeaderKey].
  func (v Header) Add(key, value string)

  // Set sets the header entries associated with key to the single element value. It replaces any existing values associated with key. The key is case insensitive; it is canonicalized by [textproto.CanonicalMIMEHeaderKey]. To use non-canonical keys, assign to the map directly.
  func (v Header) Set(key, value string)

  // Get gets the first value associated with the given key. If there are no values associated with the key, Get returns "". It is case insensitive; [textproto.CanonicalMIMEHeaderKey] is used to canonicalize the provided key. Get assumes that all keys are stored in canonical form. To use non-canonical keys, access the map directly.
  func (v Header) Get(key string) string

  // Values returns all values associated with the given key. It is case insensitive; [textproto.CanonicalMIMEHeaderKey] is used to canonicalize the provided key. To use non-canonical keys, access the map directly. The returned slice is not a copy.
  func (v Header) Values(key string) []string

  // Del deletes the values associated with key. The key is case insensitive; it is canonicalized by [CanonicalHeaderKey].
  func (v Header) Del(key string)

  // Write writes a header in wire format.
  func (v Header) Write(w io.Writer) error

  // Clone returns a copy of h or nil if h is nil.
  func (v Header) Clone() Header

  // WriteSubset writes a header in wire format. If exclude is not nil, keys where exclude[key] == true are not written. Keys are not canonicalized before checking the exclude map.
  func (v Header) WriteSubset(w io.Writer, exclude map[string]bool) error

// ParseTime parses a time header (such as the Date: header), trying each of the three formats allowed by HTTP/1.1: [TimeFormat], [time.RFC850], and [time.ANSIC].
func ParseTime(text string) (t time.Time, err error)

// CanonicalHeaderKey returns the canonical format of the header key s. The canonicalization converts the first letter and any letter following a hyphen to upper case; the rest are converted to lowercase. For example, the canonical key for "accept-encoding" is "Accept-Encoding". If s contains a space or invalid header field bytes, it is returned without modifications.
func CanonicalHeaderKey(s string) string

// Protocols is a set of HTTP protocols. The zero value is an empty set of protocols.
type Protocols struct{}

  // HTTP1 reports whether p includes HTTP/1.
  func (v Protocols) HTTP1() bool

  // SetHTTP1 adds or removes HTTP/1 from p.
  func (v Protocols) SetHTTP1(ok bool)

  // HTTP2 reports whether p includes HTTP/2.
  func (v Protocols) HTTP2() bool

  // SetHTTP2 adds or removes HTTP/2 from p.
  func (v Protocols) SetHTTP2(ok bool)

  // UnencryptedHTTP2 reports whether p includes unencrypted HTTP/2.
  func (v Protocols) UnencryptedHTTP2() bool

  // SetUnencryptedHTTP2 adds or removes unencrypted HTTP/2 from p.
  func (v Protocols) SetUnencryptedHTTP2(ok bool)

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v Protocols) String() string

// NoBody is an [io.ReadCloser] with no bytes. Read always returns EOF and Close always returns nil. It can be used in an outgoing client request to explicitly signal that a request has zero bytes. An alternative, however, is to simply set [Request.Body] to nil.
var NoBody

// PushOptions describes options for [Pusher.Push].
type PushOptions struct{}

  // Method specifies the HTTP method for the promised request. If set, it must be "GET" or "HEAD". Empty means "GET".
  Method string

  // Header specifies additional promised request headers. This cannot include HTTP/2 pseudo header fields like ":path" and ":scheme", which will be added automatically.
  Header Header

// Pusher is the interface implemented by ResponseWriters that support HTTP/2 server push. For more background, see https://tools.ietf.org/html/rfc7540#section-8.2.
type Pusher struct{}

  // Push initiates an HTTP/2 server push. This constructs a synthetic request using the given target and options, serializes that request into a PUSH_PROMISE frame, then dispatches that request using the server's request handler. If opts is nil, default options are used.
  func (v Pusher) Push(target string, opts *PushOptions) error

// HTTP2Config defines HTTP/2 configuration parameters common to both [Transport] and [Server].
type HTTP2Config struct{}

  // MaxConcurrentStreams optionally specifies the number of concurrent streams that a client may have open at a time. If zero, MaxConcurrentStreams defaults to at least 100.
  MaxConcurrentStreams int

  // StrictMaxConcurrentRequests controls whether an HTTP/2 server's concurrency limit should be respected across all connections to that server. If true, new requests sent when a connection's concurrency limit has been exceeded will block until an existing request completes. If false, an additional connection will be opened if all existing connections are at their limit.
  StrictMaxConcurrentRequests bool

  // MaxDecoderHeaderTableSize optionally specifies an upper limit for the size of the header compression table used for decoding headers sent by the peer. A valid value is less than 4MiB. If zero or invalid, a default value is used.
  MaxDecoderHeaderTableSize int

  // MaxEncoderHeaderTableSize optionally specifies an upper limit for the header compression table used for sending headers to the peer. A valid value is less than 4MiB. If zero or invalid, a default value is used.
  MaxEncoderHeaderTableSize int

  // MaxReadFrameSize optionally specifies the largest frame this endpoint is willing to read. A valid value is between 16KiB and 16MiB, inclusive. If zero or invalid, a default value is used.
  MaxReadFrameSize int

  // MaxReceiveBufferPerConnection is the maximum size of the flow control window for data received on a connection. A valid value is at least 64KiB and less than 4MiB. If invalid, a default value is used.
  MaxReceiveBufferPerConnection int

  // MaxReceiveBufferPerStream is the maximum size of the flow control window for data received on a stream (request). A valid value is less than 4MiB. If zero or invalid, a default value is used.
  MaxReceiveBufferPerStream int

  // SendPingTimeout is the timeout after which a health check using a ping frame will be carried out if no frame is received on a connection. If zero, no health check is performed.
  SendPingTimeout time.Duration

  // PingTimeout is the timeout after which a connection will be closed if a response to a ping is not received. If zero, a default of 15 seconds is used.
  PingTimeout time.Duration

  // WriteByteTimeout is the timeout after which a connection will be closed if no data can be written to it. The timeout begins when data is available to write, and is extended whenever any bytes are written.
  WriteByteTimeout time.Duration

  // PermitProhibitedCipherSuites, if true, permits the use of cipher suites prohibited by the HTTP/2 spec.
  PermitProhibitedCipherSuites bool

  // CountError, if non-nil, is called on HTTP/2 errors. It is intended to increment a metric for monitoring. The errType contains only lowercase letters, digits, and underscores (a-z, 0-9, _).
  CountError func(errType string)

// A CookieJar manages storage and use of cookies in HTTP requests.
type CookieJar struct{}

  // SetCookies handles the receipt of the cookies in a reply for the given URL. It may or may not choose to save the cookies, depending on the jar's policy and implementation.
  func (v CookieJar) SetCookies(u *url.URL, cookies []*Cookie)

  // Cookies returns the cookies to send in a request for the given URL. It is up to the implementation to honor the standard cookie use restrictions such as in RFC 6265.
  func (v CookieJar) Cookies(u *url.URL) []*Cookie

// Common HTTP methods.
const MethodGet

// Common HTTP methods.
const MethodHead

// Common HTTP methods.
const MethodPost

// Common HTTP methods.
const MethodPut

// RFC 5789
const MethodPatch

// Common HTTP methods.
const MethodDelete

// Common HTTP methods.
const MethodConnect

// Common HTTP methods.
const MethodOptions

// Common HTTP methods.
const MethodTrace

// ErrMissingFile is returned by FormFile when the provided file field name is either not present in the request or not a file field.
var ErrMissingFile

// ProtocolError represents an HTTP protocol error.
type ProtocolError struct{}

  // Error string recorded by `ProtocolError`. Access this field on the http package’s `ProtocolError` value.
  ErrorString string

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v ProtocolError) Error() string

  // Is lets http.ErrNotSupported match errors.ErrUnsupported.
  func (v ProtocolError) Is(err error) bool

// ErrNotSupported indicates that a feature is not supported.
var ErrNotSupported

// Deprecated: ErrUnexpectedTrailer is no longer returned by anything in the net/http package. Callers should not compare errors against this variable.
var ErrUnexpectedTrailer

// ErrMissingBoundary is returned by Request.MultipartReader when the request's Content-Type does not include a "boundary" parameter.
var ErrMissingBoundary

// ErrNotMultipart is returned by Request.MultipartReader when the request's Content-Type is not multipart/form-data.
var ErrNotMultipart

// Deprecated: ErrHeaderTooLong is no longer returned by anything in the net/http package. Callers should not compare errors against this variable.
var ErrHeaderTooLong

// Deprecated: ErrShortBody is no longer returned by anything in the net/http package. Callers should not compare errors against this variable.
var ErrShortBody

// Deprecated: ErrMissingContentLength is no longer returned by anything in the net/http package. Callers should not compare errors against this variable.
var ErrMissingContentLength

// A Request represents an HTTP request received by a server or to be sent by a client.
type Request struct{}

  // Method specifies the HTTP method (GET, POST, PUT, etc.). For client requests, an empty string means GET.
  Method string

  // URL specifies either the URI being requested (for server requests) or the URL to access (for client requests).
  URL *url.URL

  // The protocol version for incoming server requests.
  Proto string

  // 1
  ProtoMajor int

  // 0
  ProtoMinor int

  // Header contains the request header fields either received by the server or to be sent by the client.
  Header Header

  // Body is the request's body.
  Body io.ReadCloser

  // GetBody defines an optional func to return a new copy of Body. It is used for client requests when a redirect requires reading the body more than once. Use of GetBody still requires setting Body.
  GetBody func() (io.ReadCloser, error)

  // ContentLength records the length of the associated content. The value -1 indicates that the length is unknown. Values >= 0 indicate that the given number of bytes may be read from Body.
  ContentLength int64

  // TransferEncoding lists the transfer encodings from outermost to innermost. An empty list denotes the "identity" encoding. TransferEncoding can usually be ignored; chunked encoding is automatically added and removed as necessary when sending and receiving requests.
  TransferEncoding []string

  // Close indicates whether to close the connection after replying to this request (for servers) or after sending this request and reading its response (for clients).
  Close bool

  // For server requests, Host specifies the host on which the URL is sought. For HTTP/1 (per RFC 7230, section 5.4), this is either the value of the "Host" header or the host name given in the URL itself. For HTTP/2, it is the value of the ":authority" pseudo-header field. It may be of the form "host:port". For international domain names, Host may be in Punycode or Unicode form. Use golang.org/x/net/idna to convert it to either format if needed. To prevent DNS rebinding attacks, server Handlers should validate that the Host header has a value for which the Handler considers itself authoritative. The included ServeMux supports patterns registered to particular host names and thus protects its registered Handlers.
  Host string

  // Form contains the parsed form data, including both the URL field's query parameters and the PATCH, POST, or PUT form data. This field is only available after ParseForm is called. The HTTP client ignores Form and uses Body instead.
  Form url.Values

  // PostForm contains the parsed form data from PATCH, POST or PUT body parameters.
  PostForm url.Values

  // MultipartForm is the parsed multipart form, including file uploads. This field is only available after ParseMultipartForm is called. The HTTP client ignores MultipartForm and uses Body instead.
  MultipartForm *multipart.Form

  // Trailer specifies additional headers that are sent after the request body.
  Trailer Header

  // RemoteAddr allows HTTP servers and other software to record the network address that sent the request, usually for logging. This field is not filled in by ReadRequest and has no defined format. The HTTP server in this package sets RemoteAddr to an "IP:port" address before invoking a handler. This field is ignored by the HTTP client.
  RemoteAddr string

  // RequestURI is the unmodified request-target of the Request-Line (RFC 7230, Section 3.1.1) as sent by the client to a server. Usually the URL field should be used instead. It is an error to set this field in an HTTP client request.
  RequestURI string

  // TLS allows HTTP servers and other software to record information about the TLS connection on which the request was received. This field is not filled in by ReadRequest. The HTTP server in this package sets the field for TLS-enabled connections before invoking a handler; otherwise it leaves the field nil. This field is ignored by the HTTP client.
  TLS *tls.ConnectionState

  // Cancel is an optional channel whose closure indicates that the client request should be regarded as canceled. Not all implementations of RoundTripper may support Cancel.
  Cancel <-chan struct{}

  // Response is the redirect response which caused this request to be created. This field is only populated during client redirects.
  Response *Response

  // Pattern is the [ServeMux] pattern that matched the request. It is empty if the request was not matched against a pattern.
  Pattern string

  // Context returns the request's context. To change the context, use [Request.Clone] or [Request.WithContext].
  func (v Request) Context() context.Context

  // WithContext returns a shallow copy of r with its context changed to ctx. The provided ctx must be non-nil.
  func (v Request) WithContext(ctx context.Context) *Request

  // Clone returns a deep copy of r with its context changed to ctx. The provided ctx must be non-nil.
  func (v Request) Clone(ctx context.Context) *Request

  // ProtoAtLeast reports whether the HTTP protocol used in the request is at least major.minor.
  func (v Request) ProtoAtLeast(major, minor int) bool

  // UserAgent returns the client's User-Agent, if sent in the request.
  func (v Request) UserAgent() string

  // Cookies parses and returns the HTTP cookies sent with the request.
  func (v Request) Cookies() []*Cookie

  // CookiesNamed parses and returns the named HTTP cookies sent with the request or an empty slice if none matched.
  func (v Request) CookiesNamed(name string) []*Cookie

  // Cookie returns the named cookie provided in the request or [ErrNoCookie] if not found. If multiple cookies match the given name, only one cookie will be returned.
  func (v Request) Cookie(name string) (*Cookie, error)

  // AddCookie adds a cookie to the request. Per RFC 6265 section 5.4, AddCookie does not attach more than one [Cookie] header field. That means all cookies, if any, are written into the same line, separated by semicolon. AddCookie only sanitizes c's name and value, and does not sanitize a Cookie header already present in the request.
  func (v Request) AddCookie(c *Cookie)

  // Referer returns the referring URL, if sent in the request.
  func (v Request) Referer() string

  // MultipartReader returns a MIME multipart reader if this is a multipart/form-data or a multipart/mixed POST request, else returns nil and an error. Use this function instead of [Request.ParseMultipartForm] to process the request body as a stream.
  func (v Request) MultipartReader() (*multipart.Reader, error)

  // Write writes an HTTP/1.1 request, which is the header and body, in wire format. This method consults the following fields of the request:
  func (v Request) Write(w io.Writer) error

  // WriteProxy is like [Request.Write] but writes the request in the form expected by an HTTP proxy. In particular, [Request.WriteProxy] writes the initial Request-URI line of the request with an absolute URI, per section 5.3 of RFC 7230, including the scheme and host. In either case, WriteProxy also writes a Host header, using either r.Host or r.URL.Host.
  func (v Request) WriteProxy(w io.Writer) error

  // BasicAuth returns the username and password provided in the request's Authorization header, if the request uses HTTP Basic Authentication. See RFC 2617, Section 2.
  func (v Request) BasicAuth() (username, password string, ok bool)

  // SetBasicAuth sets the request's Authorization header to use HTTP Basic Authentication with the provided username and password.
  func (v Request) SetBasicAuth(username, password string)

  // ParseForm populates r.Form and r.PostForm.
  func (v Request) ParseForm() error

  // ParseMultipartForm parses a request body as multipart/form-data. The whole request body is parsed and up to a total of maxMemory bytes of its file parts are stored in memory, with the remainder stored on disk in temporary files. ParseMultipartForm calls [Request.ParseForm] if necessary. If ParseForm returns an error, ParseMultipartForm returns it but also continues parsing the request body. After one call to ParseMultipartForm, subsequent calls have no effect.
  func (v Request) ParseMultipartForm(maxMemory int64) error

  // FormValue returns the first value for the named component of the query. The precedence order: 1. application/x-www-form-urlencoded form body (POST, PUT, PATCH only) 2. query parameters (always) 3. multipart/form-data form body (always)
  func (v Request) FormValue(key string) string

  // PostFormValue returns the first value for the named component of the POST, PUT, or PATCH request body. URL query parameters are ignored. PostFormValue calls [Request.ParseMultipartForm] and [Request.ParseForm] if necessary and ignores any errors returned by these functions. If key is not present, PostFormValue returns the empty string.
  func (v Request) PostFormValue(key string) string

  // FormFile returns the first file for the provided form key. FormFile calls [Request.ParseMultipartForm] and [Request.ParseForm] if necessary.
  func (v Request) FormFile(key string) (multipart.File, *multipart.FileHeader, error)

  // PathValue returns the value for the named path wildcard in the [ServeMux] pattern that matched the request. It returns the empty string if the request was not matched against a pattern or there is no such wildcard in the pattern.
  func (v Request) PathValue(name string) string

  // SetPathValue sets name to value, so that subsequent calls to r.PathValue(name) return value. It does not unescape value.
  func (v Request) SetPathValue(name, value string)

// ErrNoCookie is returned by Request's Cookie method when a cookie is not found.
var ErrNoCookie

// ParseHTTPVersion parses an HTTP version string according to RFC 7230, section 2.6. "HTTP/1.0" returns (1, 0, true). Note that strings without a minor version, such as "HTTP/2", are not valid.
func ParseHTTPVersion(vers string) (major, minor int, ok bool)

// NewRequest wraps [NewRequestWithContext] using [context.Background].
func NewRequest(method, url string, body io.Reader) (*Request, error)

// NewRequestWithContext returns a new [Request] given a method, URL, and optional body.
func NewRequestWithContext(ctx context.Context, method, url string, body io.Reader) (*Request, error)

// ReadRequest reads and parses an incoming request from b.
func ReadRequest(b *bufio.Reader) (*Request, error)

// MaxBytesReader is similar to [io.LimitReader] but is intended for limiting the size of incoming request bodies. In contrast to io.LimitReader, MaxBytesReader's result is a ReadCloser, returns a non-nil error of type [*MaxBytesError] for a Read beyond the limit, and closes the underlying reader when its Close method is called.
func MaxBytesReader(w ResponseWriter, r io.ReadCloser, n int64) io.ReadCloser

// MaxBytesError is returned by [MaxBytesReader] when its read limit is exceeded.
type MaxBytesError struct{}

  // Limit recorded by `MaxBytesError`. Access this field on the http package’s `MaxBytesError` value.
  Limit int64

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v MaxBytesError) Error() string

// Response represents the response from an HTTP request.
type Response struct{}

  // e.g. "200 OK"
  Status string

  // e.g. 200
  StatusCode int

  // e.g. "HTTP/1.0"
  Proto string

  // e.g. 1
  ProtoMajor int

  // e.g. 0
  ProtoMinor int

  // Header maps header keys to values. If the response had multiple headers with the same key, they may be concatenated, with comma delimiters. (RFC 7230, section 3.2.2 requires that multiple headers be semantically equivalent to a comma-delimited sequence.) When Header values are duplicated by other fields in this struct (e.g., ContentLength, TransferEncoding, Trailer), the field values are authoritative.
  Header Header

  // Body represents the response body.
  Body io.ReadCloser

  // ContentLength records the length of the associated content. The value -1 indicates that the length is unknown. Unless Request.Method is "HEAD", values >= 0 indicate that the given number of bytes may be read from Body.
  ContentLength int64

  // Contains transfer encodings from outer-most to inner-most. Value is nil, means that "identity" encoding is used.
  TransferEncoding []string

  // Close records whether the header directed that the connection be closed after reading Body. The value is advice for clients: neither ReadResponse nor Response.Write ever closes a connection.
  Close bool

  // Uncompressed reports whether the response was sent compressed but was decompressed by the http package. When true, reading from Body yields the uncompressed content instead of the compressed content actually set from the server, ContentLength is set to -1, and the "Content-Length" and "Content-Encoding" fields are deleted from the responseHeader. To get the original response from the server, set Transport.DisableCompression to true.
  Uncompressed bool

  // Trailer maps trailer keys to values in the same format as Header.
  Trailer Header

  // Request is the request that was sent to obtain this Response. Request's Body is nil (having already been consumed). This is only populated for Client requests.
  Request *Request

  // TLS contains information about the TLS connection on which the response was received. It is nil for unencrypted responses. The pointer is shared between responses and should not be modified.
  TLS *tls.ConnectionState

  // Cookies parses and returns the cookies set in the Set-Cookie headers.
  func (v Response) Cookies() []*Cookie

  // Location returns the URL of the response's "Location" header, if present. Relative redirects are resolved relative to [Response.Request]. [ErrNoLocation] is returned if no Location header is present.
  func (v Response) Location() (*url.URL, error)

  // ProtoAtLeast reports whether the HTTP protocol used in the response is at least major.minor.
  func (v Response) ProtoAtLeast(major, minor int) bool

  // Write writes r to w in the HTTP/1.x server response format, including the status line, headers, body, and optional trailer.
  func (v Response) Write(w io.Writer) error

// ErrNoLocation is returned by the [Response.Location] method when no Location header is present.
var ErrNoLocation

// ReadResponse reads and returns an HTTP response from r. The req parameter optionally specifies the [Request] that corresponds to this [Response]. If nil, a GET request is assumed. Clients must call resp.Body.Close when finished reading resp.Body. After that call, clients can inspect resp.Trailer to find key/value pairs included in the response trailer.
func ReadResponse(r *bufio.Reader, req *Request) (*Response, error)

// A ResponseController is used by an HTTP handler to control the response.
type ResponseController struct{}

  // Flush flushes buffered data to the client.
  func (v ResponseController) Flush() error

  // Hijack lets the caller take over the connection. See the [Hijacker] interface for details.
  func (v ResponseController) Hijack() (net.Conn, *bufio.ReadWriter, error)

  // SetReadDeadline sets the deadline for reading the entire request, including the body. Reads from the request body after the deadline has been exceeded will return an error. A zero value means no deadline.
  func (v ResponseController) SetReadDeadline(deadline time.Time) error

  // SetWriteDeadline sets the deadline for writing the response. Writes to the response body after the deadline has been exceeded will not block, but may succeed if the data has been buffered. A zero value means no deadline.
  func (v ResponseController) SetWriteDeadline(deadline time.Time) error

  // EnableFullDuplex indicates that the request handler will interleave reads from [Request.Body] with writes to the [ResponseWriter].
  func (v ResponseController) EnableFullDuplex() error

// NewResponseController creates a [ResponseController] for a request.
func NewResponseController(rw ResponseWriter) *ResponseController

// ErrBodyNotAllowed is returned by ResponseWriter.Write calls when the HTTP method or response code does not permit a body.
var ErrBodyNotAllowed

// ErrHijacked is returned by ResponseWriter.Write calls when the underlying connection has been hijacked using the Hijacker interface. A zero-byte write on a hijacked connection will return ErrHijacked without any other side effects.
var ErrHijacked

// ErrContentLength is returned by ResponseWriter.Write calls when a Handler set a Content-Length response header with a declared size and then attempted to write more bytes than declared.
var ErrContentLength

// Deprecated: ErrWriteAfterFlush is no longer returned by anything in the net/http package. Callers should not compare errors against this variable.
var ErrWriteAfterFlush

// A Handler responds to an HTTP request.
type Handler struct{}

  // Serve HTTP for `Handler`. See [the package reference](https://pkg.go.dev/net/http#Handler.ServeHTTP).
  func (v Handler) ServeHTTP(ResponseWriter, *Request)

// A ResponseWriter interface is used by an HTTP handler to construct an HTTP response.
type ResponseWriter struct{}

  // Header returns the header map that will be sent by [ResponseWriter.WriteHeader]. The [Header] map also is the mechanism with which [Handler] implementations can set HTTP trailers.
  func (v ResponseWriter) Header() Header

  // Write writes the data to the connection as part of an HTTP reply.
  func (v ResponseWriter) Write([]byte) (int, error)

  // WriteHeader sends an HTTP response header with the provided status code.
  func (v ResponseWriter) WriteHeader(statusCode int)

// The Flusher interface is implemented by ResponseWriters that allow an HTTP handler to flush buffered data to the client.
type Flusher struct{}

  // Flush sends any buffered data to the client.
  func (v Flusher) Flush()

// The Hijacker interface is implemented by ResponseWriters that allow an HTTP handler to take over the connection.
type Hijacker struct{}

  // Hijack lets the caller take over the connection. After a call to Hijack the HTTP server library will not do anything else with the connection.
  func (v Hijacker) Hijack() (net.Conn, *bufio.ReadWriter, error)

// The CloseNotifier interface is implemented by ResponseWriters which allow detecting when the underlying connection has gone away.
type CloseNotifier struct{}

  // CloseNotify returns a channel that receives at most a single value (true) when the client connection has gone away.
  func (v CloseNotifier) CloseNotify() <-chan bool

// ServerContextKey is a context key. It can be used in HTTP handlers with Context.Value to access the server that started the handler. The associated value will be of type *Server.
var ServerContextKey

// LocalAddrContextKey is a context key. It can be used in HTTP handlers with Context.Value to access the local address the connection arrived on. The associated value will be of type net.Addr.
var LocalAddrContextKey

// TrailerPrefix is a magic prefix for [ResponseWriter.Header] map keys that, if present, signals that the map entry is actually for the response trailers, and not the response headers. The prefix is stripped after the ServeHTTP call finishes and the values are sent in the trailers.
const TrailerPrefix

// 1 MB
const DefaultMaxHeaderBytes

// DefaultMaxHeaderValueCount is the maximum permitted number of header values in an HTTP request. This can be overridden by setting [Server.MaxHeaderValueCount].
const DefaultMaxHeaderValueCount

// TimeFormat is the time format to use when generating times in HTTP headers. It is like [time.RFC1123] but hard-codes GMT as the time zone. The time being formatted must be in UTC for Format to generate the correct format.
const TimeFormat

// ErrAbortHandler is a sentinel panic value to abort a handler. While any panic from ServeHTTP aborts the response to the client, panicking with ErrAbortHandler also suppresses logging of a stack trace to the server's error log.
var ErrAbortHandler

// The HandlerFunc type is an adapter to allow the use of ordinary functions as HTTP handlers. If f is a function with the appropriate signature, HandlerFunc(f) is a [Handler] that calls f.
type HandlerFunc struct{}

  // ServeHTTP calls f(w, r).
  func (v HandlerFunc) ServeHTTP(w ResponseWriter, r *Request)

// Error replies to the request with the specified error message and HTTP code. It does not otherwise end the request; the caller should ensure no further writes are done to w. The error message should be plain text.
func Error(w ResponseWriter, error string, code int)

// NotFound replies to the request with an HTTP 404 not found error.
func NotFound(w ResponseWriter, r *Request)

// NotFoundHandler returns a simple request handler that replies to each request with a “404 page not found” reply.
func NotFoundHandler() Handler

// StripPrefix returns a handler that serves HTTP requests by removing the given prefix from the request URL's Path (and RawPath if set) and invoking the handler h. StripPrefix handles a request for a path that doesn't begin with prefix by replying with an HTTP 404 not found error. The prefix must match exactly: if the prefix in the request contains escaped characters the reply is also an HTTP 404 not found error.
func StripPrefix(prefix string, h Handler) Handler

// Redirect replies to the request with a redirect to url, which may be a path relative to the request path. Any non-ASCII characters in url will be percent-encoded, but existing percent encodings will not be changed.
func Redirect(w ResponseWriter, r *Request, url string, code int)

// RedirectHandler returns a request handler that redirects each request it receives to the given url using the given status code.
func RedirectHandler(url string, code int) Handler

// ServeMux is an HTTP request multiplexer. It matches the URL of each incoming request against a list of registered patterns and calls the handler for the pattern that most closely matches the URL.
type ServeMux struct{}

  // Handler returns the handler to use for the given request, consulting r.Method, r.Host, and r.URL.Path. It always returns a non-nil handler. If the path is not in its canonical form, the handler will be an internally-generated handler that redirects to the canonical path. If the host contains a port, it is ignored when matching handlers.
  func (v ServeMux) Handler(r *Request) (h Handler, pattern string)

  // ServeHTTP dispatches the request to the handler whose pattern most closely matches the request URL.
  func (v ServeMux) ServeHTTP(w ResponseWriter, r *Request)

  // Handle registers the handler for the given pattern. If the given pattern conflicts with one that is already registered or if the pattern is invalid, Handle panics.
  func (v ServeMux) Handle(pattern string, handler Handler)

  // HandleFunc registers the handler function for the given pattern. If the given pattern conflicts with one that is already registered or if the pattern is invalid, HandleFunc panics.
  func (v ServeMux) HandleFunc(pattern string, handler func(ResponseWriter, *Request))

// NewServeMux allocates and returns a new [ServeMux].
func NewServeMux() *ServeMux

// DefaultServeMux is the default [ServeMux] used by [Serve].
var DefaultServeMux

// Handle registers the handler for the given pattern in [DefaultServeMux]. The documentation for [ServeMux] explains how patterns are matched.
func Handle(pattern string, handler Handler)

// HandleFunc registers the handler function for the given pattern in [DefaultServeMux]. The documentation for [ServeMux] explains how patterns are matched.
func HandleFunc(pattern string, handler func(ResponseWriter, *Request))

// Serve accepts incoming HTTP connections on the listener l, creating a new service goroutine for each. The service goroutines read requests and then call handler to reply to them.
func Serve(l net.Listener, handler Handler) error

// ServeTLS accepts incoming HTTPS connections on the listener l, creating a new service goroutine for each. The service goroutines read requests and then call handler to reply to them.
func ServeTLS(l net.Listener, handler Handler, certFile, keyFile string) error

// A Server defines parameters for running an HTTP server. The zero value for Server is a valid configuration.
type Server struct{}

  // Addr optionally specifies the TCP address for the server to listen on, in the form "host:port". If empty, ":http" (port 80) is used. The service names are defined in RFC 6335 and assigned by IANA. See net.Dial for details of the address format.
  Addr string

  // handler to invoke, http.DefaultServeMux if nil
  Handler Handler

  // DisableGeneralOptionsHandler, if true, passes "OPTIONS *" requests to the Handler, otherwise responds with 200 OK and Content-Length: 0.
  DisableGeneralOptionsHandler bool

  // TLSConfig optionally provides a TLS configuration for use by ServeTLS and ListenAndServeTLS. Note that this value is cloned by ServeTLS and ListenAndServeTLS, so it's not possible to modify the configuration with methods like tls.Config.SetSessionTicketKeys. To use SetSessionTicketKeys, use Server.Serve with a TLS Listener instead.
  TLSConfig *tls.Config

  // ReadTimeout is the maximum duration for reading the entire request, including the body. A zero or negative value means there will be no timeout.
  ReadTimeout time.Duration

  // ReadHeaderTimeout is the amount of time allowed to read request headers. The connection's read deadline is reset after reading the headers and the Handler can decide what is considered too slow for the body. If zero, the value of ReadTimeout is used. If negative, or if zero and ReadTimeout is zero or negative, there is no timeout.
  ReadHeaderTimeout time.Duration

  // WriteTimeout is the maximum duration before timing out writes of the response. It is reset whenever a new request's header is read. Like ReadTimeout, it does not let Handlers make decisions on a per-request basis. A zero or negative value means there will be no timeout.
  WriteTimeout time.Duration

  // IdleTimeout is the maximum amount of time to wait for the next request when keep-alives are enabled. If zero, the value of ReadTimeout is used. If negative, or if zero and ReadTimeout is zero or negative, there is no timeout.
  IdleTimeout time.Duration

  // MaxHeaderBytes controls the maximum number of bytes the server will read parsing the request header's keys and values, including the request line. It does not limit the size of the request body. If zero, DefaultMaxHeaderBytes is used.
  MaxHeaderBytes int

  // MaxHeaderValueCount controls the maximum number of header values that the server is willing to parse from a request. If zero, DefaultMaxHeaderValueCount is used. Comma-separated values in a single header line are counted once, while values sent as multiple header lines are counted multiple times. An exception to this is the Trailer header, whose comma-separated values are counted separately, as each of them is expected to be received later as an individual trailer header line.
  MaxHeaderValueCount int

  // TLSNextProto optionally specifies a function to take over ownership of the provided TLS connection when an ALPN protocol upgrade has occurred. The map key is the protocol name negotiated. The Handler argument should be used to handle HTTP requests and will initialize the Request's TLS and RemoteAddr if not already set. The connection is automatically closed when the function returns. If TLSNextProto is not nil, HTTP/2 support is not enabled automatically.
  TLSNextProto map[string]func(*Server, *tls.Conn, Handler)

  // ConnState specifies an optional callback function that is called when a client connection changes state. See the ConnState type and associated constants for details.
  ConnState func(net.Conn, ConnState)

  // ErrorLog specifies an optional logger for errors accepting connections, unexpected behavior from handlers, and underlying FileSystem errors. If nil, logging is done via the log package's standard logger.
  ErrorLog *log.Logger

  // BaseContext optionally specifies a function that returns the base context for incoming requests on this server. The provided Listener is the specific Listener that's about to start accepting requests. If BaseContext is nil, the default is context.Background(). If non-nil, it must return a non-nil context.
  BaseContext func(net.Listener) context.Context

  // ConnContext optionally specifies a function that modifies the context used for a new connection c. The provided ctx is derived from the base context and has a ServerContextKey value.
  ConnContext func(ctx context.Context, c net.Conn) context.Context

  // HTTP2 configures HTTP/2 connections.
  HTTP2 *HTTP2Config

  // Protocols is the set of protocols accepted by the server.
  Protocols *Protocols

  // DisableClientPriority specifies whether client-specified priority, as specified in RFC 9218, should be respected or not.
  DisableClientPriority bool

  // Close immediately closes all active net.Listeners and any connections in state [StateNew], [StateActive], or [StateIdle]. For a graceful shutdown, use [Server.Shutdown].
  func (v Server) Close() error

  // Shutdown gracefully shuts down the server without interrupting any active connections. Shutdown works by first closing all open listeners, then closing all idle connections, and then waiting indefinitely for connections to return to idle and then shut down. If the provided context expires before the shutdown is complete, Shutdown returns the context's error, otherwise it returns any error returned from closing the [Server]'s underlying Listener(s).
  func (v Server) Shutdown(ctx context.Context) error

  // RegisterOnShutdown registers a function to call on [Server.Shutdown]. This can be used to gracefully shutdown connections that have undergone ALPN protocol upgrade or that have been hijacked. This function should start protocol-specific graceful shutdown, but should not wait for shutdown to complete.
  func (v Server) RegisterOnShutdown(f func())

  // ListenAndServe listens on the TCP network address s.Addr and then calls [Serve] to handle requests on incoming connections. Accepted connections are configured to enable TCP keep-alives.
  func (v Server) ListenAndServe() error

  // Serve accepts incoming connections on the Listener l, creating a new service goroutine for each. The service goroutines read requests and then call s.Handler to reply to them.
  func (v Server) Serve(l net.Listener) error

  // ServeTLS accepts incoming connections on the Listener l, creating a new service goroutine for each. The service goroutines perform TLS setup and then read requests, calling s.Handler to reply to them.
  func (v Server) ServeTLS(l net.Listener, certFile, keyFile string) error

  // SetKeepAlivesEnabled controls whether HTTP keep-alives are enabled. By default, keep-alives are always enabled. Only very resource-constrained environments or servers in the process of shutting down should disable them.
  func (v Server) SetKeepAlivesEnabled(v bool)

  // ListenAndServeTLS listens on the TCP network address s.Addr and then calls [ServeTLS] to handle requests on incoming TLS connections. Accepted connections are configured to enable TCP keep-alives.
  func (v Server) ListenAndServeTLS(certFile, keyFile string) error

// A ConnState represents the state of a client connection to a server. It's used by the optional [Server.ConnState] hook.
type ConnState struct{}

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v ConnState) String() string

// StateNew represents a new connection that is expected to send a request immediately. Connections begin at this state and then transition to either StateActive or StateClosed.
const StateNew ConnState

// StateActive represents a connection that has read 1 or more bytes of a request. The Server.ConnState hook for StateActive fires before the request has entered a handler and doesn't fire again until the request has been handled. After the request is handled, the state transitions to StateClosed, StateHijacked, or StateIdle. For HTTP/2, StateActive fires on the transition from zero to one active request, and only transitions away once all active requests are complete. That means that ConnState cannot be used to do per-request work; ConnState only notes the overall state of the connection.
const StateActive ConnState

// StateIdle represents a connection that has finished handling a request and is in the keep-alive state, waiting for a new request. Connections transition from StateIdle to either StateActive or StateClosed.
const StateIdle ConnState

// StateHijacked represents a hijacked connection. This is a terminal state. It does not transition to StateClosed.
const StateHijacked ConnState

// StateClosed represents a closed connection. This is a terminal state. Hijacked connections do not transition to StateClosed.
const StateClosed ConnState

// AllowQuerySemicolons returns a handler that serves requests by converting any unescaped semicolons in the URL query to ampersands, and invoking the handler h.
func AllowQuerySemicolons(h Handler) Handler

// ErrServerClosed is returned by the [Server.Serve], [ServeTLS], [ListenAndServe], and [ListenAndServeTLS] methods after a call to [Server.Shutdown] or [Server.Close].
var ErrServerClosed

// ListenAndServe listens on the TCP network address addr and then calls [Serve] with handler to handle requests on incoming connections. Accepted connections are configured to enable TCP keep-alives.
func ListenAndServe(addr string, handler Handler) error

// ListenAndServeTLS acts identically to [ListenAndServe], except that it expects HTTPS connections. Additionally, files containing a certificate and matching private key for the server must be provided. If the certificate is signed by a certificate authority, the certFile should be the concatenation of the server's certificate, any intermediates, and the CA's certificate.
func ListenAndServeTLS(addr, certFile, keyFile string, handler Handler) error

// TimeoutHandler returns a [Handler] that runs h with the given time limit.
func TimeoutHandler(h Handler, dt time.Duration, msg string) Handler

// ErrHandlerTimeout is returned on [ResponseWriter] Write calls in handlers which have timed out.
var ErrHandlerTimeout

// MaxBytesHandler returns a [Handler] that runs h with its [ResponseWriter] and [Request.Body] wrapped by a MaxBytesReader.
func MaxBytesHandler(h Handler, n int64) Handler

// DetectContentType implements the algorithm described at https://mimesniff.spec.whatwg.org/ to determine the Content-Type of the given data. It considers at most the first 512 bytes of data. DetectContentType always returns a valid MIME type: if it cannot determine a more specific one, it returns "application/octet-stream".
func DetectContentType(data []byte) string

// RFC 9110, 15.2.1
const StatusContinue

// RFC 9110, 15.2.2
const StatusSwitchingProtocols

// RFC 2518, 10.1
const StatusProcessing

// RFC 8297
const StatusEarlyHints

// RFC 9110, 15.3.1
const StatusOK

// RFC 9110, 15.3.2
const StatusCreated

// RFC 9110, 15.3.3
const StatusAccepted

// RFC 9110, 15.3.4
const StatusNonAuthoritativeInfo

// RFC 9110, 15.3.5
const StatusNoContent

// RFC 9110, 15.3.6
const StatusResetContent

// RFC 9110, 15.3.7
const StatusPartialContent

// RFC 4918, 11.1
const StatusMultiStatus

// RFC 5842, 7.1
const StatusAlreadyReported

// RFC 3229, 10.4.1
const StatusIMUsed

// RFC 9110, 15.4.1
const StatusMultipleChoices

// RFC 9110, 15.4.2
const StatusMovedPermanently

// RFC 9110, 15.4.3
const StatusFound

// RFC 9110, 15.4.4
const StatusSeeOther

// RFC 9110, 15.4.5
const StatusNotModified

// RFC 9110, 15.4.6
const StatusUseProxy

// RFC 9110, 15.4.8
const StatusTemporaryRedirect

// RFC 9110, 15.4.9
const StatusPermanentRedirect

// RFC 9110, 15.5.1
const StatusBadRequest

// RFC 9110, 15.5.2
const StatusUnauthorized

// RFC 9110, 15.5.3
const StatusPaymentRequired

// RFC 9110, 15.5.4
const StatusForbidden

// RFC 9110, 15.5.5
const StatusNotFound

// RFC 9110, 15.5.6
const StatusMethodNotAllowed

// RFC 9110, 15.5.7
const StatusNotAcceptable

// RFC 9110, 15.5.8
const StatusProxyAuthRequired

// RFC 9110, 15.5.9
const StatusRequestTimeout

// RFC 9110, 15.5.10
const StatusConflict

// RFC 9110, 15.5.11
const StatusGone

// RFC 9110, 15.5.12
const StatusLengthRequired

// RFC 9110, 15.5.13
const StatusPreconditionFailed

// RFC 9110, 15.5.14
const StatusRequestEntityTooLarge

// RFC 9110, 15.5.15
const StatusRequestURITooLong

// RFC 9110, 15.5.16
const StatusUnsupportedMediaType

// RFC 9110, 15.5.17
const StatusRequestedRangeNotSatisfiable

// RFC 9110, 15.5.18
const StatusExpectationFailed

// RFC 9110, 15.5.19 (Unused)
const StatusTeapot

// RFC 9110, 15.5.20
const StatusMisdirectedRequest

// RFC 9110, 15.5.21
const StatusUnprocessableEntity

// RFC 4918, 11.3
const StatusLocked

// RFC 4918, 11.4
const StatusFailedDependency

// RFC 8470, 5.2.
const StatusTooEarly

// RFC 9110, 15.5.22
const StatusUpgradeRequired

// RFC 6585, 3
const StatusPreconditionRequired

// RFC 6585, 4
const StatusTooManyRequests

// RFC 6585, 5
const StatusRequestHeaderFieldsTooLarge

// RFC 7725, 3
const StatusUnavailableForLegalReasons

// RFC 9110, 15.6.1
const StatusInternalServerError

// RFC 9110, 15.6.2
const StatusNotImplemented

// RFC 9110, 15.6.3
const StatusBadGateway

// RFC 9110, 15.6.4
const StatusServiceUnavailable

// RFC 9110, 15.6.5
const StatusGatewayTimeout

// RFC 9110, 15.6.6
const StatusHTTPVersionNotSupported

// RFC 2295, 8.1
const StatusVariantAlsoNegotiates

// RFC 4918, 11.5
const StatusInsufficientStorage

// RFC 5842, 7.2
const StatusLoopDetected

// RFC 2774, 7
const StatusNotExtended

// RFC 6585, 6
const StatusNetworkAuthenticationRequired

// StatusText returns a text for the HTTP status code. It returns the empty string if the code is unknown.
func StatusText(code int) string

// ErrLineTooLong is returned when reading request or response bodies with malformed chunked encoding.
var ErrLineTooLong

// ErrBodyReadAfterClose is returned when reading a [Request] or [Response] Body after the body has been closed. This typically happens when the body is read after an HTTP [Handler] calls WriteHeader or Write on its [ResponseWriter].
var ErrBodyReadAfterClose

// DefaultTransport is the default implementation of [Transport] and is used by [DefaultClient]. It establishes network connections as needed and caches them for reuse by subsequent calls. It uses HTTP proxies as directed by the environment variables HTTP_PROXY, HTTPS_PROXY and NO_PROXY (or the lowercase versions thereof).
var DefaultTransport RoundTripper

// DefaultMaxIdleConnsPerHost is the default value of [Transport]'s MaxIdleConnsPerHost.
const DefaultMaxIdleConnsPerHost

// ProxyFromEnvironment returns the URL of the proxy to use for a given request, as indicated by the environment variables HTTP_PROXY, HTTPS_PROXY and NO_PROXY (or the lowercase versions thereof). Requests use the proxy from the environment variable matching their scheme, unless excluded by NO_PROXY.
func ProxyFromEnvironment(req *Request) (*url.URL, error)

// ProxyURL returns a proxy function (for use in a [Transport]) that always returns the same URL.
func ProxyURL(fixedURL *url.URL) func(*Request) (*url.URL, error)

// ErrSkipAltProtocol is a sentinel error value defined by Transport.RegisterProtocol.
var ErrSkipAltProtocol
