const std = @import("std");

/// Handles a single connection lifecycle.
pub const Server = struct {

  /// Initialize an HTTP server that can respond to multiple requests on the same
  /// connection.
  ///
  /// The buffer of `in` must be large enough to store the client's entire HTTP
  /// header, otherwise `receiveHead` returns `error.HttpHeadersOversize`.
  ///
  /// The returned `Server` is ready for `receiveHead` to be called.
  pub fn init(in: *Reader, out: *Writer) Server { unreachable; }

  /// Use `std.http.Server.ReceiveHeadError` from `std.http.Server`. See `Server.zig` for the target-specific definition.
  pub const ReceiveHeadError = undefined;

  /// Call `std.http.Server.receiveHead(s: *Server)`. The result type is `ReceiveHeadError!Request`.
  pub fn receiveHead(s: *Server) ReceiveHeadError!Request { unreachable; }

  /// The `std.http.Server.Request` struct in `std.http.Server`.
  pub const Request = struct {

    /// Field of `std.http.Server.Request` with type `*Server`.
    server: *Server,

    /// Pointers in this struct are invalidated when the request body stream is
    /// initialized.
    head: Head,

    /// Field of `std.http.Server.Request` with type `[]const u8`.
    head_buffer: []const u8,

    /// Field of `std.http.Server.Request` with type `?RespondError`. Defaults to `null`.
    respond_err: ?RespondError,

    /// Use `std.http.Server.Request.RespondError` from `std.http.Server.Request`. See `Server.zig` for the target-specific definition.
    pub const RespondError = undefined;

    /// The `std.http.Server.Request.Head` struct in `std.http.Server.Request`.
    pub const Head = struct {

      /// Field of `std.http.Server.Request.Head` with type `http.Method`.
      method: http.Method,

      /// Field of `std.http.Server.Request.Head` with type `[]const u8`.
      target: []const u8,

      /// Field of `std.http.Server.Request.Head` with type `http.Version`.
      version: http.Version,

      /// Field of `std.http.Server.Request.Head` with type `?[]const u8`.
      expect: ?[]const u8,

      /// Field of `std.http.Server.Request.Head` with type `?[]const u8`.
      content_type: ?[]const u8,

      /// Field of `std.http.Server.Request.Head` with type `?u64`.
      content_length: ?u64,

      /// Field of `std.http.Server.Request.Head` with type `http.TransferEncoding`.
      transfer_encoding: http.TransferEncoding,

      /// Field of `std.http.Server.Request.Head` with type `http.ContentEncoding`.
      transfer_compression: http.ContentEncoding,

      /// Field of `std.http.Server.Request.Head` with type `bool`.
      keep_alive: bool,

      /// Use `std.http.Server.Request.Head.ParseError` from `std.http.Server.Request.Head`. See `Server.zig` for the target-specific definition.
      pub const ParseError = undefined;

      /// Call `std.http.Server.Request.Head.parse(bytes: []const u8)`. The result type is `ParseError!Head`.
      pub fn parse(bytes: []const u8) ParseError!Head { unreachable; }
    };

    /// Call `std.http.Server.Request.iterateHeaders(r: *const Request)`. The result type is `http.HeaderIterator`.
    pub fn iterateHeaders(r: *const Request) http.HeaderIterator { unreachable; }

    /// The `std.http.Server.Request.RespondOptions` struct in `std.http.Server.Request`.
    pub const RespondOptions = struct {

      /// Field of `std.http.Server.Request.RespondOptions` with type `http.Version`. Defaults to `.@"HTTP/1.1"`.
      version: http.Version,

      /// Field of `std.http.Server.Request.RespondOptions` with type `http.Status`. Defaults to `.ok`.
      status: http.Status,

      /// Field of `std.http.Server.Request.RespondOptions` with type `?[]const u8`. Defaults to `null`.
      reason: ?[]const u8,

      /// Field of `std.http.Server.Request.RespondOptions` with type `bool`. Defaults to `true`.
      keep_alive: bool,

      /// Field of `std.http.Server.Request.RespondOptions` with type `[]const http.Header`. Defaults to `&.{}`.
      extra_headers: []const http.Header,

      /// Field of `std.http.Server.Request.RespondOptions` with type `?http.TransferEncoding`. Defaults to `null`.
      transfer_encoding: ?http.TransferEncoding,
    };

    /// Send an entire HTTP response to the client, including headers and body.
    ///
    /// Automatically handles HEAD requests by omitting the body.
    ///
    /// Unless `transfer_encoding` is specified, uses the "content-length"
    /// header.
    ///
    /// If the request contains a body and the connection is to be reused,
    /// discards the request body, leaving the Server in the `ready` state. If
    /// this discarding fails, the connection is marked as not to be reused and
    /// no error is surfaced.
    ///
    /// Asserts status is not `continue`.
    /// Asserts that "\r\n" does not occur in any header name or value.
    pub fn respond(request: *Request, content: []const u8, options: RespondOptions) ExpectContinueError!void { unreachable; }

    /// Call `std.http.Server.Request.respondUnflushed(request: *Request, content: []const u8, options: RespondOptions)`. The result type is `ExpectContinueError!void`.
    pub fn respondUnflushed(request: *Request, content: []const u8, options: RespondOptions) ExpectContinueError!void { unreachable; }

    /// The `std.http.Server.Request.RespondStreamingOptions` struct in `std.http.Server.Request`.
    pub const RespondStreamingOptions = struct {

      /// If provided, the response will use the content-length header;
      /// otherwise it will use transfer-encoding: chunked.
      content_length: ?u64,

      /// Options that are shared with the `respond` method.
      respond_options: RespondOptions,
    };

    /// The header is not guaranteed to be sent until `BodyWriter.flush` or
    /// `BodyWriter.end` is called.
    ///
    /// If the request contains a body and the connection is to be reused,
    /// discards the request body, leaving the Server in the `ready` state. If
    /// this discarding fails, the connection is marked as not to be reused and
    /// no error is surfaced.
    ///
    /// HEAD requests are handled transparently by setting the
    /// `BodyWriter.elide` flag on the returned `BodyWriter`, causing
    /// the response stream to omit the body. However, it may be worth noticing
    /// that flag and skipping any expensive work that would otherwise need to
    /// be done to satisfy the request.
    ///
    /// Asserts status is not `continue`.
    pub fn respondStreaming(request: *Request, buffer: []u8, options: RespondStreamingOptions) ExpectContinueError!http.BodyWriter { unreachable; }

    /// The `std.http.Server.Request.UpgradeRequest` union in `std.http.Server.Request`.
    pub const UpgradeRequest = union {

      /// Use `.websocket` when a `std.http.Server.Request.UpgradeRequest` value is expected.
      websocket,

      /// Use `.other` when a `std.http.Server.Request.UpgradeRequest` value is expected.
      other,

      /// Use `.none` when a `std.http.Server.Request.UpgradeRequest` value is expected.
      none,
    };

    /// Does not invalidate `request.head`.
    pub fn upgradeRequested(request: *const Request) UpgradeRequest { unreachable; }

    /// The `std.http.Server.Request.WebSocketOptions` struct in `std.http.Server.Request`.
    pub const WebSocketOptions = struct {

      /// The value from `UpgradeRequest.websocket` (sec-websocket-key header value).
      key: []const u8,

      /// Field of `std.http.Server.Request.WebSocketOptions` with type `?[]const u8`. Defaults to `null`.
      reason: ?[]const u8,

      /// Field of `std.http.Server.Request.WebSocketOptions` with type `[]const http.Header`. Defaults to `&.{}`.
      extra_headers: []const http.Header,
    };

    /// The header is not guaranteed to be sent until `WebSocket.flush` is
    /// called on the returned struct.
    pub fn respondWebSocket(request: *Request, options: WebSocketOptions) ExpectContinueError!WebSocket { unreachable; }

    /// In the case that the request contains "expect: 100-continue", this
    /// function writes the continuation header, which means it can fail with a
    /// write error. After sending the continuation header, it sets the
    /// request's expect field to `null`.
    ///
    /// Asserts that this function is only called once.
    ///
    /// See `readerExpectNone` for an infallible alternative that cannot write
    /// to the server output stream.
    pub fn readerExpectContinue(request: *Request, buffer: []u8) ExpectContinueError!*Reader { unreachable; }

    /// Asserts the expect header is `null`. The caller must handle the
    /// expectation manually and then set the value to `null` prior to calling
    /// this function.
    ///
    /// Asserts that this function is only called once.
    ///
    /// Invalidates the string memory inside `Head`.
    pub fn readerExpectNone(request: *Request, buffer: []u8) *Reader { unreachable; }

    /// Use `std.http.Server.Request.ExpectContinueError` from `std.http.Server.Request`. See `Server.zig` for the target-specific definition.
    pub const ExpectContinueError = undefined;

    /// Call `std.http.Server.Request.writeExpectContinue(request: *Request)`. The result type is `ExpectContinueError!void`.
    pub fn writeExpectContinue(request: *Request) ExpectContinueError!void { unreachable; }
  };

  /// See https://tools.ietf.org/html/rfc6455
  pub const WebSocket = struct {

    /// Field of `std.http.Server.WebSocket` with type `[]const u8`.
    key: []const u8,

    /// Field of `std.http.Server.WebSocket` with type `*Reader`.
    input: *Reader,

    /// Field of `std.http.Server.WebSocket` with type `*Writer`.
    output: *Writer,

    /// The `std.http.Server.WebSocket.Header0` struct in `std.http.Server.WebSocket`.
    pub const Header0 = struct {

      /// Field of `std.http.Server.WebSocket.Header0` with type `Opcode`.
      opcode: Opcode,

      /// Field of `std.http.Server.WebSocket.Header0` with type `u1`. Defaults to `0`.
      rsv3: u1,

      /// Field of `std.http.Server.WebSocket.Header0` with type `u1`. Defaults to `0`.
      rsv2: u1,

      /// Field of `std.http.Server.WebSocket.Header0` with type `u1`. Defaults to `0`.
      rsv1: u1,

      /// Field of `std.http.Server.WebSocket.Header0` with type `bool`.
      fin: bool,
    };

    /// The `std.http.Server.WebSocket.Header1` struct in `std.http.Server.WebSocket`.
    pub const Header1 = struct {

      /// Field of `std.http.Server.WebSocket.Header1` with type `bool`.
      mask: bool,
    };

    /// The `std.http.Server.WebSocket.Opcode` enum in `std.http.Server.WebSocket`.
    pub const Opcode = enum {

      /// Use `.continuation` when a `std.http.Server.WebSocket.Opcode` value is expected.
      continuation,

      /// Use `.text` when a `std.http.Server.WebSocket.Opcode` value is expected.
      text,

      /// Use `.binary` when a `std.http.Server.WebSocket.Opcode` value is expected.
      binary,

      /// Use `.connection_close` when a `std.http.Server.WebSocket.Opcode` value is expected.
      connection_close,

      /// Use `.ping` when a `std.http.Server.WebSocket.Opcode` value is expected.
      ping,

      /// "A Pong frame MAY be sent unsolicited. This serves as a unidirectional
      /// heartbeat. A response to an unsolicited Pong frame is not expected."
      pong,
    };

    /// Use `std.http.Server.WebSocket.ReadSmallTextMessageError` from `std.http.Server.WebSocket`. See `Server.zig` for the target-specific definition.
    pub const ReadSmallTextMessageError = undefined;

    /// The `std.http.Server.WebSocket.SmallMessage` struct in `std.http.Server.WebSocket`.
    pub const SmallMessage = struct {

      /// Can be text, binary, or ping.
      opcode: Opcode,

      /// Field of `std.http.Server.WebSocket.SmallMessage` with type `[]u8`.
      data: []u8,
    };

    /// Reads the next message from the WebSocket stream, failing if the
    /// message does not fit into the input buffer. The returned memory points
    /// into the input buffer and is invalidated on the next read.
    pub fn readSmallMessage(ws: *WebSocket) ReadSmallTextMessageError!SmallMessage { unreachable; }

    /// Call `std.http.Server.WebSocket.writeMessage(ws: *WebSocket, data: []const u8, op: Opcode)`. The result type is `Writer.Error!void`.
    pub fn writeMessage(ws: *WebSocket, data: []const u8, op: Opcode) Writer.Error!void { unreachable; }

    /// Call `std.http.Server.WebSocket.writeMessageUnflushed(ws: *WebSocket, data: []const u8, op: Opcode)`. The result type is `Writer.Error!void`.
    pub fn writeMessageUnflushed(ws: *WebSocket, data: []const u8, op: Opcode) Writer.Error!void { unreachable; }

    /// Call `std.http.Server.WebSocket.writeMessageVec(ws: *WebSocket, data: [][]const u8, op: Opcode)`. The result type is `Writer.Error!void`.
    pub fn writeMessageVec(ws: *WebSocket, data: [][]const u8, op: Opcode) Writer.Error!void { unreachable; }

    /// Call `std.http.Server.WebSocket.writeMessageVecUnflushed(ws: *WebSocket, data: [][]const u8, op: Opcode)`. The result type is `Writer.Error!void`.
    pub fn writeMessageVecUnflushed(ws: *WebSocket, data: [][]const u8, op: Opcode) Writer.Error!void { unreachable; }

    /// Call `std.http.Server.WebSocket.flush(ws: *WebSocket)`. The result type is `Writer.Error!void`.
    pub fn flush(ws: *WebSocket) Writer.Error!void { unreachable; }
  };
};
