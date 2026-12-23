// Package rpc provides access to the exported methods of an object across a network or other I/O connection.
package rpc // import "net/rpc"

// ServerError represents an error that has been returned from the remote side of the RPC connection.
type ServerError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ServerError) Error() string

// The RPC client is closing or closed and can no longer accept new calls.
var ErrShutdown

// Call represents an active RPC.
type Call struct{}

  // The name of the service and method to call.
  ServiceMethod string

  // The argument to the function (*struct).
  Args any

  // The reply from the function (*struct).
  Reply any

  // After completion, the error status.
  Error error

  // Receives *Call when Go is complete.
  Done chan *Call

// Client represents an RPC Client. There may be multiple outstanding Calls associated with a single Client, and a Client may be used by multiple goroutines simultaneously.
type Client struct{}

  // Close calls the underlying codec's Close method. If the connection is already shutting down, [ErrShutdown] is returned.
  func (v Client) Close() error

  // Go invokes the function asynchronously. It returns the [Call] structure representing the invocation. The done channel will signal when the call is complete by returning the same Call object. If done is nil, Go will allocate a new channel. If non-nil, done must be buffered or Go will deliberately crash.
  func (v Client) Go(serviceMethod string, args any, reply any, done chan *Call) *Call

  // Call invokes the named function, waits for it to complete, and returns its error status.
  func (v Client) Call(serviceMethod string, args any, reply any) error

// A ClientCodec implements writing of RPC requests and reading of RPC responses for the client side of an RPC session. The client calls [ClientCodec.WriteRequest] to write a request to the connection and calls [ClientCodec.ReadResponseHeader] and [ClientCodec.ReadResponseBody] in pairs to read responses. The client calls [ClientCodec.Close] when finished with the connection. ReadResponseBody may be called with a nil argument to force the body of the response to be read and then discarded. See [NewClient]'s comment for information about concurrent access.
type ClientCodec struct{}

  // Write request for `ClientCodec`. Check the returned error before using the result.
  func (v ClientCodec) WriteRequest(*Request, any) error

  // Read response header for `ClientCodec`. Check the returned error before using the result.
  func (v ClientCodec) ReadResponseHeader(*Response) error

  // Read response body for `ClientCodec`. Check the returned error before using the result.
  func (v ClientCodec) ReadResponseBody(any) error

  // Release the file or stream held by `ClientCodec`. Check the returned error before discarding the handle.
  func (v ClientCodec) Close() error

// NewClient returns a new [Client] to handle requests to the set of services at the other end of the connection. It adds a buffer to the write side of the connection so the header and payload are sent as a unit.
func NewClient(conn io.ReadWriteCloser) *Client

// NewClientWithCodec is like [NewClient] but uses the specified codec to encode requests and decode responses.
func NewClientWithCodec(codec ClientCodec) *Client

// DialHTTP connects to an HTTP RPC server at the specified network address listening on the default HTTP RPC path.
func DialHTTP(network, address string) (*Client, error)

// DialHTTPPath connects to an HTTP RPC server at the specified network address and path.
func DialHTTPPath(network, address, path string) (*Client, error)

// Dial connects to an RPC server at the specified network address.
func Dial(network, address string) (*Client, error)

// Defaults used by HandleHTTP
const DefaultRPCPath

// Default debug path identifier in `net/rpc`. Refer to it as `rpc.DefaultDebugPath` in comparisons.
const DefaultDebugPath

// Request is a header written before every RPC call. It is used internally but documented here as an aid to debugging, such as when analyzing network traffic.
type Request struct{}

  // format: "Service.Method"
  ServiceMethod string

  // sequence number chosen by client
  Seq uint64

// Response is a header written before every RPC return. It is used internally but documented here as an aid to debugging, such as when analyzing network traffic.
type Response struct{}

  // echoes that of the Request
  ServiceMethod string

  // echoes that of the request
  Seq uint64

  // error, if any.
  Error string

// Server represents an RPC Server.
type Server struct{}

  // Register publishes in the server the set of methods of the receiver value that satisfy the following conditions: - exported method of exported type - two arguments, both of exported type - the second argument is a pointer - one return value, of type error
  func (v Server) Register(rcvr any) error

  // RegisterName is like [Register] but uses the provided name for the type instead of the receiver's concrete type.
  func (v Server) RegisterName(name string, rcvr any) error

  // ServeConn runs the server on a single connection. ServeConn blocks, serving the connection until the client hangs up. The caller typically invokes ServeConn in a go statement. ServeConn uses the gob wire format (see package gob) on the connection. To use an alternate codec, use [ServeCodec]. See [NewClient]'s comment for information about concurrent access.
  func (v Server) ServeConn(conn io.ReadWriteCloser)

  // ServeCodec is like [ServeConn] but uses the specified codec to decode requests and encode responses.
  func (v Server) ServeCodec(codec ServerCodec)

  // ServeRequest is like [ServeCodec] but synchronously serves a single request. It does not close the codec upon completion.
  func (v Server) ServeRequest(codec ServerCodec) error

  // Accept accepts connections on the listener and serves requests for each incoming connection. Accept blocks until the listener returns a non-nil error. The caller typically invokes Accept in a go statement.
  func (v Server) Accept(lis net.Listener)

  // ServeHTTP implements an [http.Handler] that answers RPC requests.
  func (v Server) ServeHTTP(w http.ResponseWriter, req *http.Request)

  // HandleHTTP registers an HTTP handler for RPC messages on rpcPath, and a debugging handler on debugPath. It is still necessary to invoke [http.Serve](), typically in a go statement.
  func (v Server) HandleHTTP(rpcPath, debugPath string)

// NewServer returns a new [Server].
func NewServer() *Server

// DefaultServer is the default instance of [*Server].
var DefaultServer

// Register publishes the receiver's methods in the [DefaultServer].
func Register(rcvr any) error

// RegisterName is like [Register] but uses the provided name for the type instead of the receiver's concrete type.
func RegisterName(name string, rcvr any) error

// A ServerCodec implements reading of RPC requests and writing of RPC responses for the server side of an RPC session. The server calls [ServerCodec.ReadRequestHeader] and [ServerCodec.ReadRequestBody] in pairs to read requests from the connection, and it calls [ServerCodec.WriteResponse] to write a response back. The server calls [ServerCodec.Close] when finished with the connection. ReadRequestBody may be called with a nil argument to force the body of the request to be read and discarded. See [NewClient]'s comment for information about concurrent access.
type ServerCodec struct{}

  // Read request header for `ServerCodec`. Check the returned error before using the result.
  func (v ServerCodec) ReadRequestHeader(*Request) error

  // Read request body for `ServerCodec`. Check the returned error before using the result.
  func (v ServerCodec) ReadRequestBody(any) error

  // Write response for `ServerCodec`. Check the returned error before using the result.
  func (v ServerCodec) WriteResponse(*Response, any) error

  // Close can be called multiple times and must be idempotent.
  func (v ServerCodec) Close() error

// ServeConn runs the [DefaultServer] on a single connection. ServeConn blocks, serving the connection until the client hangs up. The caller typically invokes ServeConn in a go statement. ServeConn uses the gob wire format (see package gob) on the connection. To use an alternate codec, use [ServeCodec]. See [NewClient]'s comment for information about concurrent access.
func ServeConn(conn io.ReadWriteCloser)

// ServeCodec is like [ServeConn] but uses the specified codec to decode requests and encode responses.
func ServeCodec(codec ServerCodec)

// ServeRequest is like [ServeCodec] but synchronously serves a single request. It does not close the codec upon completion.
func ServeRequest(codec ServerCodec) error

// Accept accepts connections on the listener and serves requests to [DefaultServer] for each incoming connection. Accept blocks; the caller typically invokes it in a go statement.
func Accept(lis net.Listener)

// HandleHTTP registers an HTTP handler for RPC messages to [DefaultServer] on [DefaultRPCPath] and a debugging handler on [DefaultDebugPath]. It is still necessary to invoke [http.Serve](), typically in a go statement.
func HandleHTTP()
