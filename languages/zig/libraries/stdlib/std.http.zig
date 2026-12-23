const std = @import("std");

/// Access `std.http` after `const std = @import("std");`.
pub const http = struct {

  /// The `std.http.Version` enum in `std.http`.
  pub const Version = enum {
  };

  /// https://developer.mozilla.org/en-US/docs/Web/HTTP/Methods
  ///
  /// https://datatracker.ietf.org/doc/html/rfc7231#section-4 Initial definition
  ///
  /// https://datatracker.ietf.org/doc/html/rfc5789#section-2 PATCH
  ///
  /// https://datatracker.ietf.org/doc/html/rfc10008#name-query-method QUERY
  pub const Method = enum {

    /// Use `.GET` when a `std.http.Method` value is expected.
    GET,

    /// Use `.HEAD` when a `std.http.Method` value is expected.
    HEAD,

    /// Use `.POST` when a `std.http.Method` value is expected.
    POST,

    /// Use `.PUT` when a `std.http.Method` value is expected.
    PUT,

    /// Use `.DELETE` when a `std.http.Method` value is expected.
    DELETE,

    /// Use `.CONNECT` when a `std.http.Method` value is expected.
    CONNECT,

    /// Use `.OPTIONS` when a `std.http.Method` value is expected.
    OPTIONS,

    /// Use `.TRACE` when a `std.http.Method` value is expected.
    TRACE,

    /// Use `.PATCH` when a `std.http.Method` value is expected.
    PATCH,

    /// Use `.QUERY` when a `std.http.Method` value is expected.
    QUERY,

    /// Returns true if a request of this method is allowed to have a body
    /// Actual behavior from servers may vary and should still be checked
    pub fn requestHasBody(m: Method) bool { unreachable; }

    /// Returns true if a response to this method is allowed to have a body
    /// Actual behavior from clients may vary and should still be checked
    pub fn responseHasBody(m: Method) bool { unreachable; }

    /// An HTTP method is safe if it doesn't alter the state of the server.
    ///
    /// https://developer.mozilla.org/en-US/docs/Glossary/Safe/HTTP
    ///
    /// https://datatracker.ietf.org/doc/html/rfc7231#section-4.2.1
    pub fn safe(m: Method) bool { unreachable; }

    /// An HTTP method is idempotent if an identical request can be made once
    /// or several times in a row with the same effect while leaving the server
    /// in the same state.
    ///
    /// https://developer.mozilla.org/en-US/docs/Glossary/Idempotent
    ///
    /// https://datatracker.ietf.org/doc/html/rfc7231#section-4.2.2
    pub fn idempotent(m: Method) bool { unreachable; }

    /// A cacheable response can be stored to be retrieved and used later,
    /// saving a new request to the server.
    ///
    /// https://developer.mozilla.org/en-US/docs/Glossary/cacheable
    ///
    /// https://datatracker.ietf.org/doc/html/rfc7231#section-4.2.3
    pub fn cacheable(m: Method) bool { unreachable; }
  };

  /// https://developer.mozilla.org/en-US/docs/Web/HTTP/Status
  pub const Status = enum {

    /// Call `std.http.Status.phrase(self: Status)`. The result type is `?[]const u8`.
    pub fn phrase(self: Status) ?[]const u8 { unreachable; }

    /// The `std.http.Status.Class` enum in `std.http.Status`.
    pub const Class = enum {

      /// Use `.informational` when a `std.http.Status.Class` value is expected.
      informational,

      /// Use `.success` when a `std.http.Status.Class` value is expected.
      success,

      /// Use `.redirect` when a `std.http.Status.Class` value is expected.
      redirect,

      /// Use `.client_error` when a `std.http.Status.Class` value is expected.
      client_error,

      /// Use `.server_error` when a `std.http.Status.Class` value is expected.
      server_error,
    };

    /// Call `std.http.Status.class(self: Status)`. The result type is `Class`.
    pub fn class(self: Status) Class { unreachable; }
  };

  /// compression is intentionally omitted here since it is handled in `ContentEncoding`.
  pub const TransferEncoding = enum {

    /// Use `.chunked` when a `std.http.TransferEncoding` value is expected.
    chunked,

    /// Use `.none` when a `std.http.TransferEncoding` value is expected.
    none,
  };

  /// The `std.http.ContentEncoding` enum in `std.http`.
  pub const ContentEncoding = enum {

    /// Use `.zstd` when a `std.http.ContentEncoding` value is expected.
    zstd,

    /// Use `.gzip` when a `std.http.ContentEncoding` value is expected.
    gzip,

    /// Use `.deflate` when a `std.http.ContentEncoding` value is expected.
    deflate,

    /// Use `.compress` when a `std.http.ContentEncoding` value is expected.
    compress,

    /// Use `.identity` when a `std.http.ContentEncoding` value is expected.
    identity,

    /// Call `std.http.ContentEncoding.fromString(s: []const u8)`. The result type is `?ContentEncoding`.
    pub fn fromString(s: []const u8) ?ContentEncoding { unreachable; }

    /// Call `std.http.ContentEncoding.minBufferCapacity(ce: ContentEncoding)`. The result type is `usize`.
    pub fn minBufferCapacity(ce: ContentEncoding) usize { unreachable; }
  };

  /// The `std.http.Connection` enum in `std.http`.
  pub const Connection = enum {

    /// Use `.keep_alive` when a `std.http.Connection` value is expected.
    keep_alive,

    /// Use `.close` when a `std.http.Connection` value is expected.
    close,
  };

  /// The `std.http.Side` enum in `std.http`.
  pub const Side = enum {

    /// Use `.request` when a `std.http.Side` value is expected.
    request,

    /// Use `.response` when a `std.http.Side` value is expected.
    response,
  };

  /// The `std.http.Header` struct in `std.http`.
  pub const Header = struct {

    /// Field of `std.http.Header` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.http.Header` with type `[]const u8`.
    value: []const u8,
  };

  /// The `std.http.Reader` struct in `std.http`.
  pub const Reader = struct {

    /// Field of `std.http.Reader` with type `*std.Io.Reader`.
    in: *std.Io.Reader,

    /// This is preallocated memory that might be used by `bodyReader`. That
    /// function might return a pointer to this field, or a different
    /// `*std.Io.Reader`. Advisable to not access this field directly.
    interface: std.Io.Reader,

    /// Keeps track of whether the stream is ready to accept a new request,
    /// making invalid API usage cause assertion failures rather than HTTP
    /// protocol violations.
    state: State,

    /// HTTP trailer bytes. These are at the end of a transfer-encoding:
    /// chunked message. This data is available only after calling one of the
    /// "end" functions and points to data inside the buffer of `in`, and is
    /// therefore invalidated on the next call to `receiveHead`, or any other
    /// read from `in`.
    trailers: []const u8,

    /// Field of `std.http.Reader` with type `?BodyError`. Defaults to `null`.
    body_err: ?BodyError,

    /// Field of `std.http.Reader` with type `usize`.
    max_head_len: usize,

    /// Whether this is a reader over a request, sent by a client; or a response, sent by a server.
    side: Side,

    /// The `std.http.Reader.RemainingChunkLen` enum in `std.http.Reader`.
    pub const RemainingChunkLen = enum {

      /// Use `.head` when a `std.http.Reader.RemainingChunkLen` value is expected.
      head,

      /// Use `.n` when a `std.http.Reader.RemainingChunkLen` value is expected.
      n,

      /// Use `.rn` when a `std.http.Reader.RemainingChunkLen` value is expected.
      rn,

      /// Call `std.http.Reader.RemainingChunkLen.init(integer: u64)`. The result type is `RemainingChunkLen`.
      pub fn init(integer: u64) RemainingChunkLen { unreachable; }

      /// Call `std.http.Reader.RemainingChunkLen.int(rcl: RemainingChunkLen)`. The result type is `u64`.
      pub fn int(rcl: RemainingChunkLen) u64 { unreachable; }
    };

    /// The `std.http.Reader.State` union in `std.http.Reader`.
    pub const State = union {

      /// The stream is available to be used for the first time, or reused.
      ready,

      /// Use `.received_head` when a `std.http.Reader.State` value is expected.
      received_head,

      /// The stream goes until the connection is closed.
      body_none,

      /// Use `.body_remaining_content_length` when a `std.http.Reader.State` value is expected.
      body_remaining_content_length,

      /// Use `.body_remaining_chunk_len` when a `std.http.Reader.State` value is expected.
      body_remaining_chunk_len,

      /// The stream would be eligible for another HTTP request, however the
      /// client and server did not negotiate a persistent connection.
      closing,
    };

    /// Use `std.http.Reader.BodyError` from `std.http.Reader`. See `http.zig` for the target-specific definition.
    pub const BodyError = undefined;

    /// Use `std.http.Reader.HeadError` from `std.http.Reader`. See `http.zig` for the target-specific definition.
    pub const HeadError = undefined;

    /// Buffers the entire head inside `in`.
    ///
    /// The resulting memory is invalidated by any subsequent consumption of
    /// the input stream.
    pub fn receiveHead(reader: *Reader) HeadError![]const u8 { unreachable; }

    /// If compressed body has been negotiated this will return compressed bytes.
    ///
    /// Asserts only called once and after `receiveHead`.
    ///
    /// See also:
    /// * `interfaceDecompressing`
    pub fn bodyReader(reader: *Reader, transfer_buffer: []u8, transfer_encoding: TransferEncoding, content_length: ?u64) *std.Io.Reader { unreachable; }

    /// If compressed body has been negotiated this will return decompressed bytes.
    ///
    /// Asserts only called once and after `receiveHead`.
    ///
    /// See also:
    /// * `interface`
    pub fn bodyReaderDecompressing(reader: *Reader, transfer_buffer: []u8, transfer_encoding: TransferEncoding, content_length: ?u64, content_encoding: ContentEncoding, decompress: *Decompress, decompress_buffer: []u8) *std.Io.Reader { unreachable; }
  };

  /// The `std.http.Decompress` union in `std.http`.
  pub const Decompress = union {

    /// Use `.flate` when a `std.http.Decompress` value is expected.
    flate,

    /// Use `.zstd` when a `std.http.Decompress` value is expected.
    zstd,

    /// Use `.none` when a `std.http.Decompress` value is expected.
    none,

    /// Call `std.http.Decompress.init(decompress: *Decompress, transfer_reader: *std.Io.Reader, buffer: []u8, content_encoding: ContentEncoding)`. The result type is `*std.Io.Reader`.
    pub fn init(decompress: *Decompress, transfer_reader: *std.Io.Reader, buffer: []u8, content_encoding: ContentEncoding) *std.Io.Reader { unreachable; }
  };

  /// Request or response body.
  pub const BodyWriter = struct {

    /// Until the lifetime of `BodyWriter` ends, it is illegal to modify the
    /// state of this other than via methods of `BodyWriter`.
    http_protocol_output: *Writer,

    /// Field of `std.http.BodyWriter` with type `State`.
    state: State,

    /// Field of `std.http.BodyWriter` with type `Writer`.
    writer: Writer,

    /// Associated `Client.Request`, if applicable, used to tell the request
    /// that the body has been written and the connection is safe to reuse.
    client_request: ?*Client.Request,

    /// Use `std.http.BodyWriter.Error` from `std.http.BodyWriter`. Defined as `Writer.Error`.
    pub const Error = Writer.Error;

    /// The `std.http.BodyWriter.State` union in `std.http.BodyWriter`.
    pub const State = union {

      /// End of connection signals the end of the stream.
      none,

      /// As a debugging utility, counts down to zero as bytes are written.
      content_length,

      /// Each chunk is wrapped in a header and trailer.
      /// This length is the the number of bytes to be written before the
      /// next header. This includes +2 for the `\r\n` trailer and is zero
      /// for the beginning of the stream.
      chunk_len,

      /// Cleanly finished stream; connection can be reused.
      end,

      /// Use `std.http.BodyWriter.State.init_chunked` from `std.http.BodyWriter.State`. Defined as `.{ .chunk_len = 0 }`.
      pub const init_chunked: State = .{ .chunk_len = 0 };
    };

    /// Call `std.http.BodyWriter.isEliding(w: *const BodyWriter)`. The result type is `bool`.
    pub fn isEliding(w: *const BodyWriter) bool { unreachable; }

    /// Sends all buffered data across `BodyWriter.http_protocol_output`.
    pub fn flush(w: *BodyWriter) Error!void { unreachable; }

    /// When using content-length, asserts that the amount of data sent matches
    /// the value sent in the header, then flushes `http_protocol_output`.
    ///
    /// When using transfer-encoding: chunked, writes the end-of-stream message
    /// with empty trailers, then flushes the stream to the system. Asserts any
    /// started chunk has been completely finished.
    ///
    /// Respects the value of `isEliding` to omit all data after the headers.
    ///
    /// See also:
    /// * `endUnflushed`
    /// * `endChunked`
    pub fn end(w: *BodyWriter) Error!void { unreachable; }

    /// When using content-length, asserts that the amount of data sent matches
    /// the value sent in the header.
    ///
    /// Otherwise, transfer-encoding: chunked is being used, and it writes the
    /// end-of-stream message with empty trailers.
    ///
    /// Respects the value of `isEliding` to omit all data after the headers.
    ///
    /// Does not flush `http_protocol_output`, but does flush `writer`.
    ///
    /// See also:
    /// * `end`
    /// * `endChunked`
    pub fn endUnflushed(w: *BodyWriter) Error!void { unreachable; }

    /// The `std.http.BodyWriter.EndChunkedOptions` struct in `std.http.BodyWriter`.
    pub const EndChunkedOptions = struct {

      /// Field of `std.http.BodyWriter.EndChunkedOptions` with type `[]const Header`. Defaults to `&.{}`.
      trailers: []const Header,
    };

    /// Writes the end-of-stream message and any optional trailers, flushing
    /// the underlying stream.
    ///
    /// Asserts that the BodyWriter is using transfer-encoding: chunked.
    ///
    /// Respects the value of `isEliding` to omit all data after the headers.
    ///
    /// See also:
    /// * `endChunkedUnflushed`
    /// * `end`
    pub fn endChunked(w: *BodyWriter, options: EndChunkedOptions) Error!void { unreachable; }

    /// Writes the end-of-stream message and any optional trailers.
    ///
    /// Does not flush.
    ///
    /// Asserts that the BodyWriter is using transfer-encoding: chunked.
    ///
    /// Respects the value of `isEliding` to omit all data after the headers.
    ///
    /// See also:
    /// * `endChunked`
    /// * `endUnflushed`
    /// * `end`
    pub fn endChunkedUnflushed(w: *BodyWriter, options: EndChunkedOptions) Error!void { unreachable; }

    /// Call `std.http.BodyWriter.contentLengthDrain(w: *Writer, data: []const []const u8, splat: usize)`. The result type is `Error!usize`.
    pub fn contentLengthDrain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

    /// Call `std.http.BodyWriter.noneDrain(w: *Writer, data: []const []const u8, splat: usize)`. The result type is `Error!usize`.
    pub fn noneDrain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

    /// Call `std.http.BodyWriter.elidingDrain(w: *Writer, data: []const []const u8, splat: usize)`. The result type is `Error!usize`.
    pub fn elidingDrain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

    /// Call `std.http.BodyWriter.elidingSendFile(w: *Writer, file_reader: *File.Reader, limit: std.Io.Limit)`. The result type is `Writer.FileError!usize`.
    pub fn elidingSendFile(w: *Writer, file_reader: *File.Reader, limit: std.Io.Limit) Writer.FileError!usize { unreachable; }

    /// Returns `null` if size cannot be computed without making any syscalls.
    pub fn noneSendFile(w: *Writer, file_reader: *File.Reader, limit: std.Io.Limit) Writer.FileError!usize { unreachable; }

    /// Call `std.http.BodyWriter.contentLengthSendFile(w: *Writer, file_reader: *File.Reader, limit: std.Io.Limit)`. The result type is `Writer.FileError!usize`.
    pub fn contentLengthSendFile(w: *Writer, file_reader: *File.Reader, limit: std.Io.Limit) Writer.FileError!usize { unreachable; }

    /// Call `std.http.BodyWriter.chunkedSendFile(w: *Writer, file_reader: *File.Reader, limit: std.Io.Limit)`. The result type is `Writer.FileError!usize`.
    pub fn chunkedSendFile(w: *Writer, file_reader: *File.Reader, limit: std.Io.Limit) Writer.FileError!usize { unreachable; }

    /// Call `std.http.BodyWriter.chunkedDrain(w: *Writer, data: []const []const u8, splat: usize)`. The result type is `Error!usize`.
    pub fn chunkedDrain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }
  };
};
