// Package httputil provides HTTP utility functions, complementing the more common ones in the net/http package.
package httputil // import "net/http/httputil"

// DumpRequestOut is like [DumpRequest] but for outgoing client requests. It includes any headers that the standard [http.Transport] adds, such as User-Agent.
func DumpRequestOut(req *http.Request, body bool) ([]byte, error)

// DumpRequest returns the given request in its HTTP/1.x wire representation. It should only be used by servers to debug client requests. The returned representation is an approximation only; some details of the initial request are lost while parsing it into an [http.Request]. In particular, the order and case of header field names are lost. The order of values in multi-valued headers is kept intact. HTTP/2 requests are dumped in HTTP/1.x form, not in their original binary representations.
func DumpRequest(req *http.Request, body bool) ([]byte, error)

// DumpResponse is like DumpRequest but dumps a response.
func DumpResponse(resp *http.Response, body bool) ([]byte, error)

// NewChunkedReader returns a new chunkedReader that translates the data read from r out of HTTP "chunked" format before returning it. The chunkedReader returns [io.EOF] when the final 0-length chunk is read.
func NewChunkedReader(r io.Reader) io.Reader

// NewChunkedWriter returns a new chunkedWriter that translates writes into HTTP "chunked" format before writing them to w. Closing the returned chunkedWriter sends the final 0-length chunk that marks the end of the stream but does not send the final CRLF that appears after trailers; trailers and the last CRLF must be written separately.
func NewChunkedWriter(w io.Writer) io.WriteCloser

// ErrLineTooLong is returned when reading malformed chunked data with lines that are too long.
var ErrLineTooLong

// Deprecated: No longer used.
var ErrPersistEOF

// Deprecated: No longer used.
var ErrClosed

// Deprecated: No longer used.
var ErrPipeline

// ServerConn is an artifact of Go's early HTTP implementation. It is low-level, old, and unused by Go's current HTTP stack. We should have deleted it before Go 1.
type ServerConn struct{}

  // Hijack detaches the [ServerConn] and returns the underlying connection as well as the read-side bufio which may have some left over data. Hijack may be called before Read has signaled the end of the keep-alive logic. The user should not call Hijack while [ServerConn.Read] or [ServerConn.Write] is in progress.
  func (v ServerConn) Hijack() (net.Conn, *bufio.Reader)

  // Close calls [ServerConn.Hijack] and then also closes the underlying connection.
  func (v ServerConn) Close() error

  // Read returns the next request on the wire. An [ErrPersistEOF] is returned if it is gracefully determined that there are no more requests (e.g. after the first request on an HTTP/1.0 connection, or after a Connection:close on a HTTP/1.1 connection).
  func (v ServerConn) Read() (*http.Request, error)

  // Pending returns the number of unanswered requests that have been received on the connection.
  func (v ServerConn) Pending() int

  // Write writes resp in response to req. To close the connection gracefully, set the Response.Close field to true. Write should be considered operational until it returns an error, regardless of any errors returned on the [ServerConn.Read] side.
  func (v ServerConn) Write(req *http.Request, resp *http.Response) error

// NewServerConn is an artifact of Go's early HTTP implementation. It is low-level, old, and unused by Go's current HTTP stack. We should have deleted it before Go 1.
func NewServerConn(c net.Conn, r *bufio.Reader) *ServerConn

// ClientConn is an artifact of Go's early HTTP implementation. It is low-level, old, and unused by Go's current HTTP stack. We should have deleted it before Go 1.
type ClientConn struct{}

  // Hijack detaches the [ClientConn] and returns the underlying connection as well as the read-side bufio which may have some left over data. Hijack may be called before the user or Read have signaled the end of the keep-alive logic. The user should not call Hijack while [ClientConn.Read] or ClientConn.Write is in progress.
  func (v ClientConn) Hijack() (c net.Conn, r *bufio.Reader)

  // Close calls [ClientConn.Hijack] and then also closes the underlying connection.
  func (v ClientConn) Close() error

  // Write writes a request. An [ErrPersistEOF] error is returned if the connection has been closed in an HTTP keep-alive sense. If req.Close equals true, the keep-alive connection is logically closed after this request and the opposing server is informed. An ErrUnexpectedEOF indicates the remote closed the underlying TCP connection, which is usually considered as graceful close.
  func (v ClientConn) Write(req *http.Request) error

  // Pending returns the number of unanswered requests that have been sent on the connection.
  func (v ClientConn) Pending() int

  // Read reads the next response from the wire. A valid response might be returned together with an [ErrPersistEOF], which means that the remote requested that this be the last request serviced. Read can be called concurrently with [ClientConn.Write], but not with another Read.
  func (v ClientConn) Read(req *http.Request) (resp *http.Response, err error)

  // Do is convenience method that writes a request and reads a response.
  func (v ClientConn) Do(req *http.Request) (*http.Response, error)

// NewClientConn is an artifact of Go's early HTTP implementation. It is low-level, old, and unused by Go's current HTTP stack. We should have deleted it before Go 1.
func NewClientConn(c net.Conn, r *bufio.Reader) *ClientConn

// NewProxyClientConn is an artifact of Go's early HTTP implementation. It is low-level, old, and unused by Go's current HTTP stack. We should have deleted it before Go 1.
func NewProxyClientConn(c net.Conn, r *bufio.Reader) *ClientConn

// A ProxyRequest contains a request to be rewritten by a [ReverseProxy].
type ProxyRequest struct{}

  // In is the request received by the proxy. The Rewrite function must not modify In.
  In *http.Request

  // Out is the request which will be sent by the proxy. The Rewrite function may modify or replace this request. Hop-by-hop headers are removed from this request before Rewrite is called.
  Out *http.Request

  // SetURL routes the outbound request to the scheme, host, and base path provided in target. If the target's path is "/base" and the incoming request was for "/dir", the target request will be for "/base/dir". To route requests without joining the incoming path, set r.Out.URL directly.
  func (v ProxyRequest) SetURL(target *url.URL)

  // SetXForwarded sets the X-Forwarded-For, X-Forwarded-Host, and X-Forwarded-Proto headers of the outbound request.
  func (v ProxyRequest) SetXForwarded()

// ReverseProxy is an HTTP Handler that takes an incoming request and sends it to another server, proxying the response back to the client.
type ReverseProxy struct{}

  // Rewrite must be a function which modifies the request into a new request to be sent using Transport. Its response is then copied back to the original client unmodified. Rewrite must not access the provided ProxyRequest or its contents after returning.
  Rewrite func(*ProxyRequest)

  // The transport used to perform proxy requests. If nil, http.DefaultTransport is used.
  Transport http.RoundTripper

  // FlushInterval specifies the flush interval to flush to the client while copying the response body. If zero, no periodic flushing is done. A negative value means to flush immediately after each write to the client. The FlushInterval is ignored when ReverseProxy recognizes a response as a streaming response, or if its ContentLength is -1; for such responses, writes are flushed to the client immediately.
  FlushInterval time.Duration

  // ErrorLog specifies an optional logger for errors that occur when attempting to proxy the request. If nil, logging is done via the log package's standard logger.
  ErrorLog *log.Logger

  // BufferPool optionally specifies a buffer pool to get byte slices for use by io.CopyBuffer when copying HTTP response bodies.
  BufferPool BufferPool

  // ModifyResponse is an optional function that modifies the Response from the backend. It is called if the backend returns a response at all, with any HTTP status code. If the backend is unreachable, the optional ErrorHandler is called without any call to ModifyResponse.
  ModifyResponse func(*http.Response) error

  // ErrorHandler is an optional function that handles errors reaching the backend or errors from ModifyResponse.
  ErrorHandler func(http.ResponseWriter, *http.Request, error)

  // Director is deprecated. Use Rewrite instead.
  Director func(*http.Request)

  // Serve HTTP for `ReverseProxy`. See [the package reference](https://pkg.go.dev/net/http/httputil#ReverseProxy.ServeHTTP).
  func (v ReverseProxy) ServeHTTP(rw http.ResponseWriter, req *http.Request)

// A BufferPool is an interface for getting and returning temporary byte slices for use by [io.CopyBuffer].
type BufferPool struct{}

  // Get for `BufferPool`. Returns `[]byte`.
  func (v BufferPool) Get() []byte

  // Put for `BufferPool`. See [the package reference](https://pkg.go.dev/net/http/httputil#BufferPool.Put).
  func (v BufferPool) Put([]byte)

// NewSingleHostReverseProxy returns a new [ReverseProxy] that routes URLs to the scheme, host, and base path provided in target. If the target's path is "/base" and the incoming request was for "/dir", the target request will be for /base/dir.
func NewSingleHostReverseProxy(target *url.URL) *ReverseProxy
