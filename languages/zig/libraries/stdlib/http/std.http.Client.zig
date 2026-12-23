const std = @import("std");

/// HTTP(S) Client implementation.
///
/// Connections are opened in a thread-safe manner, but individual Requests are not.
///
/// TLS support may be disabled via `std.options.http_disable_tls`.
pub const Client = struct {

  /// Use `std.http.Client.disable_tls` from `std.http.Client`. Defined as `std.options.http_disable_tls`.
  pub const disable_tls = std.options.http_disable_tls;

  /// A Least-Recently-Used cache of open connections to be reused.
  pub const ConnectionPool = struct {

    /// Field of `std.http.Client.ConnectionPool` with type `Io.Mutex`. Defaults to `.init`.
    mutex: Io.Mutex,

    /// Open connections that are currently in use.
    used: std.DoublyLinkedList,

    /// Open connections that are not currently in use.
    free: std.DoublyLinkedList,

    /// Field of `std.http.Client.ConnectionPool` with type `usize`. Defaults to `0`.
    free_len: usize,

    /// Field of `std.http.Client.ConnectionPool` with type `usize`. Defaults to `32`.
    free_size: usize,

    /// The criteria for a connection to be considered a match.
    pub const Criteria = struct {

      /// Field of `std.http.Client.ConnectionPool.Criteria` with type `HostName`.
      host: HostName,

      /// Field of `std.http.Client.ConnectionPool.Criteria` with type `u16`.
      port: u16,

      /// Field of `std.http.Client.ConnectionPool.Criteria` with type `Protocol`.
      protocol: Protocol,
    };

    /// Finds and acquires a connection from the connection pool matching the criteria.
    /// If no connection is found, null is returned.
    ///
    /// Threadsafe.
    pub fn findConnection(pool: *ConnectionPool, io: Io, criteria: Criteria) Io.Cancelable!?*Connection { unreachable; }

    /// Acquires an existing connection from the connection pool. This function is not threadsafe.
    pub fn acquireUnsafe(pool: *ConnectionPool, connection: *Connection) void { unreachable; }

    /// Acquires an existing connection from the connection pool. This function is threadsafe.
    pub fn acquire(pool: *ConnectionPool, io: Io, connection: *Connection) Io.Cancelable!void { unreachable; }

    /// Tries to release a connection back to the connection pool.
    /// If the connection is marked as closing, it will be closed instead.
    ///
    /// Threadsafe.
    pub fn release(pool: *ConnectionPool, connection: *Connection, io: Io) void { unreachable; }

    /// Adds a newly created node to the pool of used connections. This function is threadsafe.
    pub fn addUsed(pool: *ConnectionPool, io: Io, connection: *Connection) Io.Cancelable!void { unreachable; }

    /// Resizes the connection pool.
    ///
    /// If the new size is smaller than the current size, then idle connections will be closed until the pool is the new size.
    ///
    /// Threadsafe.
    pub fn resize(pool: *ConnectionPool, io: Io, new_size: usize) Io.Cancelable!void { unreachable; }

    /// Frees the connection pool and closes all connections within.
    ///
    /// All future operations on the connection pool will deadlock.
    ///
    /// Threadsafe.
    pub fn deinit(pool: *ConnectionPool, io: Io) void { unreachable; }
  };

  /// The `std.http.Client.Protocol` enum in `std.http.Client`.
  pub const Protocol = enum {

    /// Use `.plain` when a `std.http.Client.Protocol` value is expected.
    plain,

    /// Use `.tls` when a `std.http.Client.Protocol` value is expected.
    tls,

    /// Call `std.http.Client.Protocol.fromScheme(scheme: []const u8)`. The result type is `?Protocol`.
    pub fn fromScheme(scheme: []const u8) ?Protocol { unreachable; }

    /// Call `std.http.Client.Protocol.fromUri(uri: Uri)`. The result type is `?Protocol`.
    pub fn fromUri(uri: Uri) ?Protocol { unreachable; }
  };

  /// The `std.http.Client.Connection` struct in `std.http.Client`.
  pub const Connection = struct {

    /// Field of `std.http.Client.Connection` with type `*Client`.
    client: *Client,

    /// Field of `std.http.Client.Connection` with type `Io.net.Stream.Writer`.
    stream_writer: Io.net.Stream.Writer,

    /// Field of `std.http.Client.Connection` with type `Io.net.Stream.Reader`.
    stream_reader: Io.net.Stream.Reader,

    /// Entry in `ConnectionPool.used` or `ConnectionPool.free`.
    pool_node: std.DoublyLinkedList.Node,

    /// Field of `std.http.Client.Connection` with type `u16`.
    port: u16,

    /// Field of `std.http.Client.Connection` with type `u8`.
    host_len: u8,

    /// Field of `std.http.Client.Connection` with type `bool`.
    proxied: bool,

    /// Field of `std.http.Client.Connection` with type `bool`.
    closing: bool,

    /// Field of `std.http.Client.Connection` with type `Protocol`.
    protocol: Protocol,

    /// Use `std.http.Client.Connection.ReadError` from `std.http.Client.Connection`. Defined as `std.crypto.tls.Client.ReadError || Io.net.Stream.Reader.Error`.
    pub const ReadError = std.crypto.tls.Client.ReadError || Io.net.Stream.Reader.Error;

    /// Call `std.http.Client.Connection.getReadError(c: *const Connection)`. The result type is `?ReadError`.
    pub fn getReadError(c: *const Connection) ?ReadError { unreachable; }

    /// Call `std.http.Client.Connection.host(c: *Connection)`. The result type is `HostName`.
    pub fn host(c: *Connection) HostName { unreachable; }

    /// If this is called without calling `flush` or `end`, data will be
    /// dropped unsent.
    pub fn destroy(c: *Connection, io: Io) void { unreachable; }

    /// HTTP protocol from client to server.
    /// This either goes directly to `stream_writer`, or to a TLS client.
    pub fn writer(c: *Connection) *Writer { unreachable; }

    /// HTTP protocol from server to client.
    /// This either comes directly from `stream_reader`, or from a TLS client.
    pub fn reader(c: *Connection) *Reader { unreachable; }

    /// Call `std.http.Client.Connection.flush(c: *Connection)`. The result type is `Writer.Error!void`.
    pub fn flush(c: *Connection) Writer.Error!void { unreachable; }

    /// If the connection is a TLS connection, sends the close_notify alert.
    ///
    /// Flushes all buffers.
    pub fn end(c: *Connection) Writer.Error!void { unreachable; }
  };

  /// The `std.http.Client.Response` struct in `std.http.Client`.
  pub const Response = struct {

    /// Field of `std.http.Client.Response` with type `*Request`.
    request: *Request,

    /// Pointers in this struct are invalidated when the response body stream
    /// is initialized.
    head: Head,

    /// The `std.http.Client.Response.Head` struct in `std.http.Client.Response`.
    pub const Head = struct {

      /// Field of `std.http.Client.Response.Head` with type `[]const u8`.
      bytes: []const u8,

      /// Field of `std.http.Client.Response.Head` with type `http.Version`.
      version: http.Version,

      /// Field of `std.http.Client.Response.Head` with type `http.Status`.
      status: http.Status,

      /// Field of `std.http.Client.Response.Head` with type `[]const u8`.
      reason: []const u8,

      /// Field of `std.http.Client.Response.Head` with type `?[]const u8`. Defaults to `null`.
      location: ?[]const u8,

      /// Field of `std.http.Client.Response.Head` with type `?[]const u8`. Defaults to `null`.
      content_type: ?[]const u8,

      /// Field of `std.http.Client.Response.Head` with type `?[]const u8`. Defaults to `null`.
      content_disposition: ?[]const u8,

      /// Field of `std.http.Client.Response.Head` with type `bool`.
      keep_alive: bool,

      /// If present, the number of bytes in the response body.
      content_length: ?u64,

      /// Field of `std.http.Client.Response.Head` with type `http.TransferEncoding`. Defaults to `.none`.
      transfer_encoding: http.TransferEncoding,

      /// Field of `std.http.Client.Response.Head` with type `http.ContentEncoding`. Defaults to `.identity`.
      content_encoding: http.ContentEncoding,

      /// Use `std.http.Client.Response.Head.ParseError` from `std.http.Client.Response.Head`. See `Client.zig` for the target-specific definition.
      pub const ParseError = undefined;

      /// Call `std.http.Client.Response.Head.parse(bytes: []const u8)`. The result type is `ParseError!Head`.
      pub fn parse(bytes: []const u8) ParseError!Head { unreachable; }

      /// Call `std.http.Client.Response.Head.iterateHeaders(h: Head)`. The result type is `http.HeaderIterator`.
      pub fn iterateHeaders(h: Head) http.HeaderIterator { unreachable; }
    };

    /// If compressed body has been negotiated this will return compressed bytes.
    ///
    /// If the returned `Reader` returns `error.ReadFailed` the error is
    /// available via `bodyErr`.
    ///
    /// Asserts that this function is only called once.
    ///
    /// See also:
    /// * `readerDecompressing`
    pub fn reader(response: *Response, transfer_buffer: []u8) *Reader { unreachable; }

    /// If compressed body has been negotiated this will return decompressed bytes.
    ///
    /// If the returned `Reader` returns `error.ReadFailed` the error is
    /// available via `bodyErr`.
    ///
    /// Asserts that this function is only called once.
    ///
    /// See also:
    /// * `reader`
    pub fn readerDecompressing(response: *Response, transfer_buffer: []u8, decompress: *http.Decompress, decompress_buffer: []u8) *Reader { unreachable; }

    /// After receiving `error.ReadFailed` from the `Reader` returned by
    /// `reader` or `readerDecompressing`, this function accesses the
    /// more specific error code.
    pub fn bodyErr(response: *const Response) ?http.Reader.BodyError { unreachable; }

    /// Call `std.http.Client.Response.iterateTrailers(response: *const Response)`. The result type is `http.HeaderIterator`.
    pub fn iterateTrailers(response: *const Response) http.HeaderIterator { unreachable; }
  };

  /// The `std.http.Client.Request` struct in `std.http.Client`.
  pub const Request = struct {

    /// This field is provided so that clients can observe redirected URIs.
    ///
    /// Its backing memory is externally provided by API users when creating a
    /// request, and then again provided externally via `redirect_buffer` to
    /// `receiveHead`.
    uri: Uri,

    /// Field of `std.http.Client.Request` with type `*Client`.
    client: *Client,

    /// This is null when the connection is released.
    connection: ?*Connection,

    /// Field of `std.http.Client.Request` with type `http.Reader`.
    reader: http.Reader,

    /// Field of `std.http.Client.Request` with type `bool`.
    keep_alive: bool,

    /// Field of `std.http.Client.Request` with type `http.Method`.
    method: http.Method,

    /// Field of `std.http.Client.Request` with type `http.Version`. Defaults to `.@"HTTP/1.1"`.
    version: http.Version,

    /// Field of `std.http.Client.Request` with type `TransferEncoding`.
    transfer_encoding: TransferEncoding,

    /// Field of `std.http.Client.Request` with type `RedirectBehavior`.
    redirect_behavior: RedirectBehavior,

    /// Field of `std.http.Client.Request` with type `@TypeOf(default_accept_encoding)`. Defaults to `default_accept_encoding`.
    accept_encoding: @TypeOf(default_accept_encoding),

    /// Whether the request should handle a 100-continue response before sending the request body.
    handle_continue: bool,

    /// Standard headers that have default, but overridable, behavior.
    headers: Headers,

    /// Populated in `receiveHead`; used in `deinit` to determine whether to
    /// discard the response body to reuse the connection.
    response_content_length: ?u64,

    /// Populated in `receiveHead`; used in `deinit` to determine whether to
    /// discard the response body to reuse the connection.
    response_transfer_encoding: http.TransferEncoding,

    /// Used in `deinit` to determine whether the payload has been sent, making
    /// it safe to reuse the connection.
    payload_pending: bool,

    /// These headers are kept including when following a redirect to a
    /// different domain.
    /// Externally-owned; must outlive the Request.
    extra_headers: []const http.Header,

    /// These headers are stripped when following a redirect to a different
    /// domain.
    /// Externally-owned; must outlive the Request.
    privileged_headers: []const http.Header,

    /// Use `std.http.Client.Request.default_accept_encoding` from `std.http.Client.Request`. See `Client.zig` for the target-specific definition.
    pub const default_accept_encoding: [@typeInfo(http.ContentEncoding).@"enum".field_names.len]bool = undefined;

    /// The `std.http.Client.Request.TransferEncoding` union in `std.http.Client.Request`.
    pub const TransferEncoding = union {

      /// Use `.content_length` when a `std.http.Client.Request.TransferEncoding` value is expected.
      content_length,

      /// Use `.chunked` when a `std.http.Client.Request.TransferEncoding` value is expected.
      chunked,

      /// Use `.none` when a `std.http.Client.Request.TransferEncoding` value is expected.
      none,
    };

    /// The `std.http.Client.Request.Headers` struct in `std.http.Client.Request`.
    pub const Headers = struct {

      /// Field of `std.http.Client.Request.Headers` with type `Value`. Defaults to `.default`.
      host: Value,

      /// Field of `std.http.Client.Request.Headers` with type `Value`. Defaults to `.default`.
      authorization: Value,

      /// Field of `std.http.Client.Request.Headers` with type `Value`. Defaults to `.default`.
      user_agent: Value,

      /// Field of `std.http.Client.Request.Headers` with type `Value`. Defaults to `.default`.
      connection: Value,

      /// Field of `std.http.Client.Request.Headers` with type `Value`. Defaults to `.default`.
      accept_encoding: Value,

      /// Field of `std.http.Client.Request.Headers` with type `Value`. Defaults to `.default`.
      content_type: Value,

      /// The `std.http.Client.Request.Headers.Value` union in `std.http.Client.Request.Headers`.
      pub const Value = union {

        /// Use `.default` when a `std.http.Client.Request.Headers.Value` value is expected.
        default,

        /// Use `.omit` when a `std.http.Client.Request.Headers.Value` value is expected.
        omit,

        /// Use `.override` when a `std.http.Client.Request.Headers.Value` value is expected.
        override,
      };
    };

    /// Any value other than `not_allowed` or `unhandled` means that integer represents
    /// how many remaining redirects are allowed.
    pub const RedirectBehavior = enum {

      /// The next redirect will cause an error.
      not_allowed,

      /// Redirects are passed to the client to analyze the redirect response
      /// directly.
      unhandled,

      /// Call `std.http.Client.Request.RedirectBehavior.init(n: u16)`. The result type is `RedirectBehavior`.
      pub fn init(n: u16) RedirectBehavior { unreachable; }

      /// Call `std.http.Client.Request.RedirectBehavior.subtractOne(rb: *RedirectBehavior)`. The result type is `void`.
      pub fn subtractOne(rb: *RedirectBehavior) void { unreachable; }

      /// Call `std.http.Client.Request.RedirectBehavior.remaining(rb: RedirectBehavior)`. The result type is `u16`.
      pub fn remaining(rb: RedirectBehavior) u16 { unreachable; }
    };

    /// Returns the request's `Connection` back to the pool of the `Client`.
    pub fn deinit(r: *Request) void { unreachable; }

    /// Sends and flushes a complete request as only HTTP head, no body.
    pub fn sendBodiless(r: *Request) Writer.Error!void { unreachable; }

    /// Sends but does not flush a complete request as only HTTP head, no body.
    pub fn sendBodilessUnflushed(r: *Request) Writer.Error!void { unreachable; }

    /// Transfers the HTTP head over the connection and flushes.
    ///
    /// See also:
    /// * `sendBodyUnflushed`
    pub fn sendBody(r: *Request, buffer: []u8) Writer.Error!http.BodyWriter { unreachable; }

    /// Transfers the HTTP head and body over the connection and flushes.
    pub fn sendBodyComplete(r: *Request, body: []u8) Writer.Error!void { unreachable; }

    /// Transfers the HTTP head over the connection, which is not flushed until
    /// `BodyWriter.flush` or `BodyWriter.end` is called.
    ///
    /// See also:
    /// * `sendBody`
    pub fn sendBodyUnflushed(r: *Request, buffer: []u8) Writer.Error!http.BodyWriter { unreachable; }

    /// Use `std.http.Client.Request.ReceiveHeadError` from `std.http.Client.Request`. See `Client.zig` for the target-specific definition.
    pub const ReceiveHeadError = undefined;

    /// If handling redirects and the request has no payload, then this
    /// function will automatically follow redirects.
    ///
    /// If a request payload is present, then this function will error with
    /// `error.RedirectRequiresResend`.
    ///
    /// This function takes an auxiliary buffer to store the arbitrarily large
    /// URI which may need to be merged with the previous URI, and that data
    /// needs to survive across different connections, which is where the input
    /// buffer lives.
    ///
    /// `redirect_buffer` must outlive accesses to `Request.uri`. If this
    /// buffer capacity would be exceeded, `error.HttpRedirectLocationOversize`
    /// is returned instead. This buffer may be empty if no redirects are to be
    /// handled. RFC 9110 recommends making this at least 8000 bytes.
    ///
    /// If this fails with `error.ReadFailed` then the `Connection.getReadError`
    /// method of `r.connection` can be used to get more detailed information.
    pub fn receiveHead(r: *Request, redirect_buffer: []u8) ReceiveHeadError!Response { unreachable; }
  };

  /// The `std.http.Client.Proxy` struct in `std.http.Client`.
  pub const Proxy = struct {

    /// Field of `std.http.Client.Proxy` with type `Protocol`.
    protocol: Protocol,

    /// Field of `std.http.Client.Proxy` with type `HostName`.
    host: HostName,

    /// Field of `std.http.Client.Proxy` with type `?[]const u8`.
    authorization: ?[]const u8,

    /// Field of `std.http.Client.Proxy` with type `u16`.
    port: u16,

    /// Field of `std.http.Client.Proxy` with type `bool`.
    supports_connect: bool,
  };

  /// Release all associated resources with the client.
  ///
  /// All pending requests must be de-initialized and all active connections released
  /// before calling this function.
  pub fn deinit(client: *Client) void { unreachable; }

  /// Populates `http_proxy` and `https_proxy` via standard proxy environment variables.
  /// Asserts the client has no active connections.
  /// Uses `arena` for a few small allocations that must outlive the client, or
  /// at least until those fields are set to different values.
  pub fn initDefaultProxies(client: *Client, arena: Allocator, environ_map: *const std.process.Environ.Map) !void { unreachable; }

  /// The `std.http.Client.basic_authorization` struct in `std.http.Client`.
  pub const basic_authorization = struct {

    /// Use `std.http.Client.basic_authorization.max_user_len` from `std.http.Client.basic_authorization`. Defined as `255`.
    pub const max_user_len = 255;

    /// Use `std.http.Client.basic_authorization.max_password_len` from `std.http.Client.basic_authorization`. Defined as `255`.
    pub const max_password_len = 255;

    /// Use `std.http.Client.basic_authorization.max_value_len` from `std.http.Client.basic_authorization`. Defined as `valueLength(max_user_len, max_password_len)`.
    pub const max_value_len = valueLength(max_user_len, max_password_len);

    /// Call `std.http.Client.basic_authorization.valueLength(user_len: usize, password_len: usize)`. The result type is `usize`.
    pub fn valueLength(user_len: usize, password_len: usize) usize { unreachable; }

    /// Call `std.http.Client.basic_authorization.valueLengthFromUri(uri: Uri)`. The result type is `usize`.
    pub fn valueLengthFromUri(uri: Uri) usize { unreachable; }

    /// Call `std.http.Client.basic_authorization.value(uri: Uri, out: []u8)`. The result type is `[]u8`.
    pub fn value(uri: Uri, out: []u8) []u8 { unreachable; }

    /// Call `std.http.Client.basic_authorization.write(uri: Uri, out: *Writer)`. The result type is `Writer.Error!void`.
    pub fn write(uri: Uri, out: *Writer) Writer.Error!void { unreachable; }
  };

  /// Use `std.http.Client.ConnectTcpError` from `std.http.Client`. See `Client.zig` for the target-specific definition.
  pub const ConnectTcpError = undefined;

  /// Reuses a `Connection` if one matching `host` and `port` is already open.
  ///
  /// Threadsafe.
  pub fn connectTcp(client: *Client, host: HostName, port: u16, protocol: Protocol) ConnectTcpError!*Connection { unreachable; }

  /// The `std.http.Client.ConnectTcpOptions` struct in `std.http.Client`.
  pub const ConnectTcpOptions = struct {

    /// Field of `std.http.Client.ConnectTcpOptions` with type `HostName`.
    host: HostName,

    /// Field of `std.http.Client.ConnectTcpOptions` with type `u16`.
    port: u16,

    /// Field of `std.http.Client.ConnectTcpOptions` with type `Protocol`.
    protocol: Protocol,

    /// Field of `std.http.Client.ConnectTcpOptions` with type `?HostName`. Defaults to `null`.
    proxied_host: ?HostName,

    /// Field of `std.http.Client.ConnectTcpOptions` with type `?u16`. Defaults to `null`.
    proxied_port: ?u16,

    /// Field of `std.http.Client.ConnectTcpOptions` with type `Io.Timeout`. Defaults to `.none`.
    timeout: Io.Timeout,
  };

  /// Call `std.http.Client.connectTcpOptions(client: *Client, options: ConnectTcpOptions)`. The result type is `ConnectTcpError!*Connection`.
  pub fn connectTcpOptions(client: *Client, options: ConnectTcpOptions) ConnectTcpError!*Connection { unreachable; }

  /// Use `std.http.Client.ConnectUnixError` from `std.http.Client`. Defined as `Allocator.Error || std.posix.SocketError || error{NameTooLong} || std.posix.ConnectError || Io.Cancelable`.
  pub const ConnectUnixError = Allocator.Error || std.posix.SocketError || error{NameTooLong} || std.posix.ConnectError || Io.Cancelable;

  /// Connect to `path` as a unix domain socket. This will reuse a connection if one is already open.
  ///
  /// This function is threadsafe.
  pub fn connectUnix(client: *Client, path: []const u8) ConnectUnixError!*Connection { unreachable; }

  /// Connect to `proxied_host:proxied_port` using the specified proxy with HTTP
  /// CONNECT. This will reuse a connection if one is already open.
  ///
  /// This function is threadsafe.
  pub fn connectProxied(client: *Client, proxy: *Proxy, proxied_host: HostName, proxied_port: u16) !*Connection { unreachable; }

  /// Use `std.http.Client.ConnectError` from `std.http.Client`. Defined as `ConnectTcpError || RequestError`.
  pub const ConnectError = ConnectTcpError || RequestError;

  /// Connect to `host:port` using the specified protocol. This will reuse a
  /// connection if one is already open.
  ///
  /// If a proxy is configured for the client, then the proxy will be used to
  /// connect to the host.
  ///
  /// This function is threadsafe.
  pub fn connect(client: *Client, host: HostName, port: u16, protocol: Protocol) ConnectError!*Connection { unreachable; }

  /// Use `std.http.Client.RequestError` from `std.http.Client`. See `Client.zig` for the target-specific definition.
  pub const RequestError = undefined;

  /// The `std.http.Client.RequestOptions` struct in `std.http.Client`.
  pub const RequestOptions = struct {

    /// Field of `std.http.Client.RequestOptions` with type `http.Version`. Defaults to `.@"HTTP/1.1"`.
    version: http.Version,

    /// Automatically ignore 100 Continue responses. This assumes you don't
    /// care, and will have sent the body before you wait for the response.
    ///
    /// If this is not the case AND you know the server will send a 100
    /// Continue, set this to false and wait for a response before sending the
    /// body. If you wait AND the server does not send a 100 Continue before
    /// you finish the request, then the request *will* deadlock.
    handle_continue: bool,

    /// If false, close the connection after the one request. If true,
    /// participate in the client connection pool.
    keep_alive: bool,

    /// This field specifies whether to automatically follow redirects, and if
    /// so, how many redirects to follow before returning an error.
    ///
    /// This will only follow redirects for repeatable requests (ie. with no
    /// payload or the server has acknowledged the payload).
    redirect_behavior: Request.RedirectBehavior,

    /// Must be an already acquired connection.
    connection: ?*Connection,

    /// Standard headers that have default, but overridable, behavior.
    headers: Request.Headers,

    /// These headers are kept including when following a redirect to a
    /// different domain.
    /// Externally-owned; must outlive the Request.
    extra_headers: []const http.Header,

    /// These headers are stripped when following a redirect to a different
    /// domain.
    /// Externally-owned; must outlive the Request.
    privileged_headers: []const http.Header,
  };

  /// Open a connection to the host specified by `uri` and prepare to send a HTTP request.
  ///
  /// The caller is responsible for calling `deinit()` on the `Request`.
  /// This function is threadsafe.
  ///
  /// Asserts that "\r\n" does not occur in any header name or value.
  pub fn request(client: *Client, method: http.Method, uri: Uri, options: RequestOptions) RequestError!Request { unreachable; }

  /// The `std.http.Client.FetchOptions` struct in `std.http.Client`.
  pub const FetchOptions = struct {

    /// `null` means it will be heap-allocated. RFC 9110 recommends at least
    /// 8000 bytes.
    redirect_buffer: ?[]u8,

    /// `null` means it will be heap-allocated.
    decompress_buffer: ?[]u8,

    /// Field of `std.http.Client.FetchOptions` with type `?Request.RedirectBehavior`. Defaults to `null`.
    redirect_behavior: ?Request.RedirectBehavior,

    /// If the server sends a body, it will be written here.
    response_writer: ?*Writer,

    /// Field of `std.http.Client.FetchOptions` with type `Location`.
    location: Location,

    /// Field of `std.http.Client.FetchOptions` with type `?http.Method`. Defaults to `null`.
    method: ?http.Method,

    /// Field of `std.http.Client.FetchOptions` with type `?[]const u8`. Defaults to `null`.
    payload: ?[]const u8,

    /// Field of `std.http.Client.FetchOptions` with type `bool`. Defaults to `false`.
    raw_uri: bool,

    /// Field of `std.http.Client.FetchOptions` with type `bool`. Defaults to `true`.
    keep_alive: bool,

    /// Standard headers that have default, but overridable, behavior.
    headers: Request.Headers,

    /// These headers are kept including when following a redirect to a
    /// different domain.
    /// Externally-owned; must outlive the Request.
    extra_headers: []const http.Header,

    /// These headers are stripped when following a redirect to a different
    /// domain.
    /// Externally-owned; must outlive the Request.
    privileged_headers: []const http.Header,

    /// The `std.http.Client.FetchOptions.Location` union in `std.http.Client.FetchOptions`.
    pub const Location = union {

      /// Use `.url` when a `std.http.Client.FetchOptions.Location` value is expected.
      url,

      /// Use `.uri` when a `std.http.Client.FetchOptions.Location` value is expected.
      uri,
    };
  };

  /// The `std.http.Client.FetchResult` struct in `std.http.Client`.
  pub const FetchResult = struct {

    /// Field of `std.http.Client.FetchResult` with type `http.Status`.
    status: http.Status,
  };

  /// Use `std.http.Client.FetchError` from `std.http.Client`. See `Client.zig` for the target-specific definition.
  pub const FetchError = undefined;

  /// Perform a one-shot HTTP request with the provided options.
  ///
  /// This function is threadsafe.
  pub fn fetch(client: *Client, options: FetchOptions) FetchError!FetchResult { unreachable; }
};
