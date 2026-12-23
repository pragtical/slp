// `fasthttp` is a low-level, high-performance HTTP/1.1 server for V built on platform-native I/O multiplexing. It gives you raw control over request bytes and response bytes with a small, explicit API, and is the parallel backend used by
module fasthttp
  // Select one of the response takeover mode alternatives in `fasthttp`. Use the named variants when matching a value.
  pub enum ResponseTakeoverMode

  // Step is what an append-style handler (see ServerConfig.append_handler) returns
  // to the reactor, mirroring vanilla's handler contract:
  // - `.done` — the response is complete in `out`; the reactor sends it and keeps
  //   the connection alive (unless ResponseControl.should_close is set).
  // - `.close` — the reactor sends whatever is in `out`, then closes the connection.
  // - `.suspend` — reserved for async handlers that park on an external fd. There is
  //   no watch reactor yet, so a .suspend currently drops the connection
  //   (like vanilla's reactorless backends); it is defined now so the
  //   contract is stable when async support lands.
  pub enum Step

  // handle returns a reusable handle for waiting on or shutting down the server.
  pub fn (s Server) handle() ServerHandle

  // run starts the server and enters the main event loop (Kqueue version).
  pub fn (s Server) run() !

  // shutdown gracefully stops accepting new requests and waits for active requests to finish.
  pub fn (s ServerHandle) shutdown(params ShutdownParams) !

  // wait_till_running waits until the server transitions to its serving state.
  pub fn (s ServerHandle) wait_till_running(params WaitTillRunningParams) !int

  // decode_http_request parses a raw HTTP request from the given byte buffer
  pub fn decode_http_request(buffer []u8) !HttpRequest

  // frame_expected_total returns the full HTTP/1.1 message length (headers + body)
  // as soon as it is determinable from the bytes buffered so far: the header
  // section must be complete AND the body length known via Content-Length. Returns
  // -1 when not yet determinable — headers incomplete, a chunked body (length
  // unknown until the terminator), or no Content-Length at all.
  //
  // This is a pure sizing HINT for the read loop: it lets a large upload grow its
  // recv buffer to the exact message size in ONE allocation instead of doubling
  // toward it. The authoritative framing and limit checks stay in
  // frame_request_length_lim, which the read loop still runs once the bytes arrive.
  pub fn frame_expected_total(buf []u8) int

  // frame_head_len returns the byte offset where the body begins — the length of
  // the request head (request line + header section + the terminating CRLFCRLF) —
  // or -1 if the head is not yet complete in `buf`.
  pub fn frame_head_len(buf []u8) int

  // frame_request_length inspects the bytes received so far and returns:
  // - `-1` -> incomplete; read more bytes
  // - `total >= 0` -> a complete message occupying exactly `total` bytes is present
  //
  // It errors only on genuinely malformed framing (map to 400). Body length comes
  // from Content-Length, or from chunked decoding (Transfer-Encoding), or is zero.
  pub fn frame_request_length(buf []u8) !int

  // frame_request_length_lim is frame_request_length with optional size limits
  // (0 = unlimited, zero-cost). When a limit is exceeded it returns an error whose
  // `.code()` is the HTTP status to send: 431 (header fields too large) or 413
  // (payload too large). Other malformed framing carries code 400. Thin Result
  // wrapper over the no-Result hot-path twin frame_request_length_lim_idx: cold
  // callers (tests, decode) keep this API, while the per-request drain loop calls
  // the twin directly to skip the !int boxing.
  pub fn frame_request_length_lim(buf []u8, max_header int, max_body int) !int

  // frame_request_length_lim_idx is the no-Result hot-path twin of
  // frame_request_length_lim: it returns a plain int and never constructs a Result,
  // so the per-request success path skips the !int boxing. Returns a length >= 0
  // (complete — exactly that many bytes), -1 (incomplete — wait for more bytes), or
  // a frame_err_* sentinel that the Result wrapper maps to 400 / 413 / 431.
  pub fn frame_request_length_lim_idx(buf []u8, max_header int, max_body int) int

  // new_server creates and initializes a new Server instance.
  pub fn new_server(config ServerConfig) !&Server

  // parse_http1_request_line parses the request line of an HTTP/1.1 request.
  // spec: https://datatracker.ietf.org/doc/rfc9112/
  // request-line is the start-line for for requests
  // According to RFC 9112, the request line is structured as:
  // `request-line   = method SP request-target SP HTTP-version`
  // where:
  // METHOD is the HTTP method (e.g., GET, POST)
  // SP is a single space character
  // REQUEST-TARGET is the path or resource being requested
  // HTTP-VERSION is the version of HTTP being used (e.g., HTTP/1.1)
  // CRLF is a carriage return followed by a line feed
  // returns the position after the CRLF on success
  pub fn parse_http1_request_line(mut req HttpRequest) !int
  // Represents c in `fasthttp`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }

  // HttpRequest represents an HTTP request.
  // TODO make fields immutable
  pub struct HttpRequest {
  pub:
    // Body of `HttpRequest`. Pass to `fasthttp.parse_http1_request_line()`.
    body Slice

    // A V slice of the read buffer for convenience
    buffer []u8
    // Client conn fd of `HttpRequest`. Pass to `fasthttp.parse_http1_request_line()`.
    client_conn_fd int
    // Client conn handle of `HttpRequest`. Pass to `fasthttp.parse_http1_request_line()`.
    client_conn_handle uint
    // Header fields of `HttpRequest`. Pass to `fasthttp.parse_http1_request_line()`.
    header_fields Slice
    // Method of `HttpRequest`. Used by `parse_http1_request_line()`.
    method Slice
    // Path of `HttpRequest`. Used by `parse_http1_request_line()`.
    path Slice

    // User-defined context data (shared, set from ServerConfig.user_data)
    user_data voidptr
    // Version of `HttpRequest`. Used by `parse_http1_request_line()`.
    version Slice

    // worker_state is the value ServerConfig.make_state returned on THIS worker
    // thread (nil when no make_state is configured). It is thread-local by
    // construction — one instance per worker thread — so a handler can keep
    // per-worker resources (a DB connection, a reused render scratch buffer)
    // without any locking: `unsafe { &MyState(req.worker_state) }`.
    worker_state voidptr
  }
  // Represents HTTP response in `fasthttp`. Inspect `content`, `content_owned` and `file_path` on an instance.
  pub struct HttpResponse {
  pub:
    // Content of `HttpResponse`. Iterate over `obj.content` or inspect `obj.content.len` before indexing.
    content []u8

    // content_owned lets the backend free or move content after it has been sent.
    content_owned bool
    // File path of `HttpResponse`.
    file_path string

    // request_arena is a prealloc scope handle that must be freed after sending.
    request_arena voidptr

    // if true, close the connection after sending (Connection: close)
    should_close bool
    // Takeover mode of `HttpResponse`. Example initializer: `takeover_mode: .reusable`.
    takeover_mode ResponseTakeoverMode
  }

  // ResponseControl is the out-of-band channel for an append-style handler: the
  // handler appends the raw HTTP response bytes (status line + headers + body)
  // directly into the reused `out` buffer and sets these fields to influence how
  // the reactor treats the connection.
  pub struct ResponseControl {
  pub:

    // file_path, when set, is streamed (sendfile) after the bytes appended to
    // `out` — the zero-copy static-file path.
    file_path string

    // should_close asks the reactor to close the connection after this response.
    should_close bool

    // takeover_mode lets the handler take over the socket instead of having the
    // reactor send `out`: .manual hands the fd off entirely (SSE/WebSocket), and
    // .reusable means the handler wrote the response itself but wants the reactor
    // to keep serving the (kept-alive) connection.
    takeover_mode ResponseTakeoverMode
  }
  // Represents server in `fasthttp`. Returned by `fasthttp.new_server()`.
  pub struct Server {
  pub:
    // Active requests referenced by `Server`. Ensure the referenced value remains valid while this field is in use. Defaults to `stdatomic.new_atomic(0)`.
    active_requests &stdatomic.AtomicVal[int]
    // Append handler of `Server`. Defaults to `unsafe { nil }`.
    append_handler AppendHandler
    // Family of `Server`. Defaults to `.ip6`. Used by `run()`.
    family net.AddrFamily
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Used by `run()`.
    host string
    // Make state of `Server`. Defaults to `unsafe { nil }`.
    make_state fn () voidptr
    // Maximum request body size tracked by `Server`. Defaults to `default_max_request_body_size`.
    max_request_body_size int

    // Defaults to `8192` when omitted from the `Server` initializer.
    max_request_buffer_size int

    // kqueue fd
    poll_fd int

    // Defaults to `3000` when omitted from the `Server` initializer.
    port int
    // Request handler of `Server`. Defaults to `unsafe { nil }`.
    request_handler fn (HttpRequest) !HttpResponse
    // Running referenced by `Server`. Ensure the referenced value remains valid while this field is in use. Defaults to `stdatomic.new_atomic(false)`.
    running &stdatomic.AtomicVal[bool]
    // Shutting down referenced by `Server`. Ensure the referenced value remains valid while this field is in use. Defaults to `stdatomic.new_atomic(false)`.
    shutting_down &stdatomic.AtomicVal[bool]

    // Defaults to `-1` when omitted from the `Server` initializer.
    socket_fd int
    // Stopped referenced by `Server`. Ensure the referenced value remains valid while this field is in use. Defaults to `stdatomic.new_atomic(true)`.
    stopped &stdatomic.AtomicVal[bool]

    // Defaults to `30` when omitted from the `Server` initializer.
    timeout_in_seconds int
    // User data of `Server`. Returned by `fasthttp.new_server()`.
    user_data voidptr
  }

  // ServerConfig bundles the parameters needed to start a fasthttp server.
  pub struct ServerConfig {
  pub:

    // append_handler is the zero-copy contract (see AppendHandler): it appends the
    // raw response into the connection's reused write buffer instead of returning
    // one. When set, it is used instead of `handler`. Set exactly one of the two.
    append_handler AppendHandler
    // Set family when constructing `ServerConfig`. Defaults to `.ip6`. Used by `new_server()`.
    family net.AddrFamily

    // handler is the classic contract: it builds and returns a full HttpResponse.
    // Set exactly ONE of `handler` or `append_handler`.
    handler fn (HttpRequest) !HttpResponse

    // host is the interface address the listening socket binds to. Empty (the
    // default) keeps the historical wildcard bind — 0.0.0.0 for .ip and the
    // dual-stack :: for .ip6 — reachable on every interface. Set it to a
    // numeric address or host name (e.g. '127.0.0.1') to bind only that
    // interface. See resolve_bind_addr for the resolution rules.
    host string

    // make_state, when set, is called ONCE per worker thread at startup; the value
    // it returns reaches every request on that worker as HttpRequest.worker_state.
    // It is the lock-free per-worker state hook: each worker gets its own instance
    // (a DB connection, a reused scratch buffer) with no shared pool and no mutex.
    make_state fn () voidptr

    // max_request_body_size independently bounds buffered request payload bytes.
    // Set it to 0 only for trusted deployments that intentionally allow unlimited
    // in-memory request bodies.
    max_request_body_size int

    // Defaults to `8192` when omitted from the `ServerConfig` initializer.
    max_request_buffer_size int

    // Defaults to `3000` when omitted from the `ServerConfig` initializer.
    port int

    // Defaults to `30` when omitted from the `ServerConfig` initializer.
    timeout_in_seconds int
    // Set user data when constructing `ServerConfig`. Used by `new_server()`.
    user_data voidptr
  }

  // ServerHandle exposes lifecycle controls for a running `fasthttp.Server`.
  pub struct ServerHandle {
  }

  // ShutdownParams configures how long graceful shutdown should wait for in-flight requests.
  pub struct ShutdownParams {
  pub:

    // Defaults to `10` when omitted from the `ShutdownParams` initializer.
    retry_period_ms int
    // Set timeout when constructing `ShutdownParams`. Defaults to `time.infinite`.
    timeout time.Duration
  }
  // Represents slice in `fasthttp`. Inspect `len` and `start` on an instance.
  pub struct Slice {
  pub:
    // Number of units tracked by `Slice`. Use this count when iterating over the corresponding data.
    len int
    // Starting position of the span described by `Slice`.
    start int
  }

  // WaitTillRunningParams allows parametrizing the calls to `ServerHandle.wait_till_running()`.
  pub struct WaitTillRunningParams {
  pub:

    // Defaults to `100` when omitted from the `WaitTillRunningParams` initializer.
    max_retries int

    // Defaults to `10` when omitted from the `WaitTillRunningParams` initializer.
    retry_period_ms int
  }

  // AppendHandler is the zero-copy request handler contract: it appends the raw
  // HTTP response into the connection's reused write buffer `out` (rather than
  // allocating and returning a response), reads per-worker state via `worker_state`
  // (see ServerConfig.make_state), signals connection handling through `ctl`, and
  // returns a Step. Appending into `out` — which the reactor reuses across requests
  // and flushes for every pipelined request in one send — removes the per-request
  // response allocation that the return-a-response `handler` contract requires.
  pub type AppendHandler
