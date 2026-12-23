const std = @import("std");

/// Access `std.crypto.tls.Client` after `const std = @import("std");`.
pub const Client = struct {

  /// Use `std.crypto.tls.Client.ReadError` from `std.crypto.tls.Client`. See `Client.zig` for the target-specific definition.
  pub const ReadError = undefined;

  /// The `std.crypto.tls.Client.SslKeyLog` struct in `std.crypto.tls.Client`.
  pub const SslKeyLog = struct {

    /// Field of `std.crypto.tls.Client.SslKeyLog` with type `u64`.
    client_key_seq: u64,

    /// Field of `std.crypto.tls.Client.SslKeyLog` with type `u64`.
    server_key_seq: u64,

    /// Field of `std.crypto.tls.Client.SslKeyLog` with type `[32]u8`.
    client_random: [32]u8,

    /// Field of `std.crypto.tls.Client.SslKeyLog` with type `*Writer`.
    writer: *Writer,
  };

  /// The `Reader` supplied to `init` requires a buffer capacity
  /// at least this amount.
  pub const min_buffer_len = tls.max_ciphertext_record_len;

  /// The `std.crypto.tls.Client.Options` struct in `std.crypto.tls.Client`.
  pub const Options = struct {

    /// Field of `std.crypto.tls.Client.Options` with type `[]u8`.
    write_buffer: []u8,

    /// Field of `std.crypto.tls.Client.Options` with type `[]u8`.
    read_buffer: []u8,

    /// Cryptographically secure random bytes. The pointer is not captured; data is only
    /// read during `init`.
    entropy: *const [entropy_len]u8,

    /// Current time according to the wall clock / calendar.
    realtime_now: std.Io.Timestamp,

    /// If non-null, ssl secrets are logged to this stream. Creating such a log file allows
    /// other programs with access to that file to decrypt all traffic over this connection.
    ///
    /// Only the `writer` field is observed during the handshake (`init`).
    /// After that, the other fields are populated.
    ssl_key_log: ?*SslKeyLog,

    /// By default, reaching the end-of-stream when reading from the server will
    /// cause `error.TlsConnectionTruncated` to be returned, unless a close_notify
    /// message has been received. By setting this flag to `true`, instead, the
    /// end-of-stream will be forwarded to the application layer above TLS.
    ///
    /// This makes the application vulnerable to truncation attacks unless the
    /// application layer itself verifies that the amount of data received equals
    /// the amount of data expected, such as HTTP with the Content-Length header.
    allow_truncation_attacks: bool,

    /// Populated when `error.TlsAlert` is returned from `init`.
    alert: ?*tls.Alert,

    /// Use `std.crypto.tls.Client.Options.entropy_len` from `std.crypto.tls.Client.Options`. Defined as `240`.
    pub const entropy_len = 240;
  };

  /// Use `std.crypto.tls.Client.InitError` from `std.crypto.tls.Client`. See `Client.zig` for the target-specific definition.
  pub const InitError = undefined;

  /// Initiates a TLS handshake and establishes a TLSv1.2 or TLSv1.3 session.
  ///
  /// `host` is only borrowed during this function call.
  ///
  /// `input` is asserted to have buffer capacity at least `min_buffer_len`.
  pub fn init(input: *Reader, output: *Writer, options: Options) InitError!Client { unreachable; }

  /// Sends a `close_notify` alert, which is necessary for the server to
  /// distinguish between a properly finished TLS session, or a truncation
  /// attack.
  pub fn end(c: *Client) Writer.Error!void { unreachable; }

  /// Call `std.crypto.tls.Client.eof(c: Client)`. The result type is `bool`.
  pub fn eof(c: Client) bool { unreachable; }
};
