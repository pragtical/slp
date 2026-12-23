const std = @import("std");

/// Memoizes key information about a file handle such as:
/// * The size from calling stat, or the error that occurred therein.
/// * The current seek position.
/// * The error that occurred when trying to seek.
/// * Whether reading should be done positionally or streaming.
/// * Whether reading should be done via fd-to-fd syscalls (e.g. `sendfile`)
///   versus plain variants (e.g. `read`).
///
/// Fulfills the `Io.Reader` interface.
pub const Reader = struct {

  /// Use `std.Io.File.Reader.Error` from `std.Io.File.Reader`. Defined as `Io.Operation.FileReadStreaming.UnendingError || Io.Cancelable`.
  pub const Error = Io.Operation.FileReadStreaming.UnendingError || Io.Cancelable;

  /// Use `std.Io.File.Reader.SizeError` from `std.Io.File.Reader`. See `Reader.zig` for the target-specific definition.
  pub const SizeError = undefined;

  /// Use `std.Io.File.Reader.SeekError` from `std.Io.File.Reader`. See `Reader.zig` for the target-specific definition.
  pub const SeekError = undefined;

  /// The `std.Io.File.Reader.Mode` enum in `std.Io.File.Reader`.
  pub const Mode = enum {

    /// Use `.streaming` when a `std.Io.File.Reader.Mode` value is expected.
    streaming,

    /// Use `.positional` when a `std.Io.File.Reader.Mode` value is expected.
    positional,

    /// Avoid syscalls other than `read` and `readv`.
    streaming_simple,

    /// Avoid syscalls other than `pread` and `preadv`.
    positional_simple,

    /// Indicates reading cannot continue because of a seek failure.
    failure,

    /// Call `std.Io.File.Reader.Mode.toStreaming(m: @This())`. The result type is `@This()`.
    pub fn toStreaming(m: @This()) @This() { unreachable; }

    /// Call `std.Io.File.Reader.Mode.toSimple(m: @This())`. The result type is `@This()`.
    pub fn toSimple(m: @This()) @This() { unreachable; }
  };

  /// Call `std.Io.File.Reader.initInterface(buffer: []u8)`. The result type is `Io.Reader`.
  pub fn initInterface(buffer: []u8) Io.Reader { unreachable; }

  /// Call `std.Io.File.Reader.init(file: File, io: Io, buffer: []u8)`. The result type is `Reader`.
  pub fn init(file: File, io: Io, buffer: []u8) Reader { unreachable; }

  /// Call `std.Io.File.Reader.initSize(file: File, io: Io, buffer: []u8, size: ?u64)`. The result type is `Reader`.
  pub fn initSize(file: File, io: Io, buffer: []u8, size: ?u64) Reader { unreachable; }

  /// Positional is more threadsafe, since the global seek position is not
  /// affected, but when such syscalls are not available, preemptively
  /// initializing in streaming mode skips a failed syscall.
  pub fn initStreaming(file: File, io: Io, buffer: []u8) Reader { unreachable; }

  /// Call `std.Io.File.Reader.getSize(r: *Reader)`. The result type is `SizeError!u64`.
  pub fn getSize(r: *Reader) SizeError!u64 { unreachable; }

  /// Call `std.Io.File.Reader.seekBy(r: *Reader, offset: i64)`. The result type is `SeekError!void`.
  pub fn seekBy(r: *Reader, offset: i64) SeekError!void { unreachable; }

  /// Repositions logical read offset relative to the beginning of the file.
  pub fn seekTo(r: *Reader, offset: u64) SeekError!void { unreachable; }

  /// Call `std.Io.File.Reader.logicalPos(r: *const Reader)`. The result type is `u64`.
  pub fn logicalPos(r: *const Reader) u64 { unreachable; }

  /// Call `std.Io.File.Reader.streamMode(r: *Reader, w: *Io.Writer, limit: Io.Limit, mode: Mode)`. The result type is `Io.Reader.StreamError!usize`.
  pub fn streamMode(r: *Reader, w: *Io.Writer, limit: Io.Limit, mode: Mode) Io.Reader.StreamError!usize { unreachable; }

  /// Returns whether the stream is at the logical end.
  pub fn atEnd(r: *Reader) bool { unreachable; }
};
