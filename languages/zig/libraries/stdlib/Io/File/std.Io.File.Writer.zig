const std = @import("std");

/// Access `std.Io.File.Writer` after `const std = @import("std");`.
pub const Writer = struct {

  /// Use `std.Io.File.Writer.Mode` from `std.Io.File.Writer`. Defined as `File.Reader.Mode`.
  pub const Mode = File.Reader.Mode;

  /// Use `std.Io.File.Writer.Error` from `std.Io.File.Writer`. Defined as `Io.Operation.FileWriteStreaming.Error || Io.Cancelable`.
  pub const Error = Io.Operation.FileWriteStreaming.Error || Io.Cancelable;

  /// Use `std.Io.File.Writer.WriteFileError` from `std.Io.File.Writer`. See `Writer.zig` for the target-specific definition.
  pub const WriteFileError = undefined;

  /// Use `std.Io.File.Writer.SeekError` from `std.Io.File.Writer`. Defined as `Io.File.SeekError`.
  pub const SeekError = Io.File.SeekError;

  /// Call `std.Io.File.Writer.init(file: File, io: Io, buffer: []u8)`. The result type is `Writer`.
  pub fn init(file: File, io: Io, buffer: []u8) Writer { unreachable; }

  /// Positional is more threadsafe, since the global seek position is not
  /// affected, but when such syscalls are not available, preemptively
  /// initializing in streaming mode will skip a failed syscall.
  pub fn initStreaming(file: File, io: Io, buffer: []u8) Writer { unreachable; }

  /// Detects if `file` is terminal and sets the mode accordingly.
  pub fn initDetect(file: File, io: Io, buffer: []u8) Io.Cancelable!Writer { unreachable; }

  /// Call `std.Io.File.Writer.initInterface(buffer: []u8)`. The result type is `Io.Writer`.
  pub fn initInterface(buffer: []u8) Io.Writer { unreachable; }

  /// Call `std.Io.File.Writer.moveToReader(w: *Writer)`. The result type is `File.Reader`.
  pub fn moveToReader(w: *Writer) File.Reader { unreachable; }

  /// Call `std.Io.File.Writer.drain(io_w: *Io.Writer, data: []const []const u8, splat: usize)`. The result type is `Io.Writer.Error!usize`.
  pub fn drain(io_w: *Io.Writer, data: []const []const u8, splat: usize) Io.Writer.Error!usize { unreachable; }

  /// Call `std.Io.File.Writer.sendFile(io_w: *Io.Writer, file_reader: *Io.File.Reader, limit: Io.Limit)`. The result type is `Io.Writer.FileError!usize`.
  pub fn sendFile(io_w: *Io.Writer, file_reader: *Io.File.Reader, limit: Io.Limit) Io.Writer.FileError!usize { unreachable; }

  /// Call `std.Io.File.Writer.seekTo(w: *Writer, offset: u64)`. The result type is `(SeekError || Io.Writer.Error)!void`.
  pub fn seekTo(w: *Writer, offset: u64) (SeekError || Io.Writer.Error)!void { unreachable; }

  /// Call `std.Io.File.Writer.logicalPos(w: *const Writer)`. The result type is `u64`.
  pub fn logicalPos(w: *const Writer) u64 { unreachable; }

  /// Asserts that no data is currently buffered.
  pub fn seekToUnbuffered(w: *Writer, offset: u64) SeekError!void { unreachable; }

  /// Use `std.Io.File.Writer.EndError` from `std.Io.File.Writer`. Defined as `File.SetLengthError || Io.Writer.Error`.
  pub const EndError = File.SetLengthError || Io.Writer.Error;

  /// Flushes any buffered data and sets the end position of the file.
  ///
  /// If not overwriting existing contents, then calling `interface.flush`
  /// directly is sufficient.
  ///
  /// Flush failure is handled by setting `err` so that it can be handled
  /// along with other write failures.
  pub fn end(w: *Writer) EndError!void { unreachable; }

  /// Convenience method for calling `Io.Writer.flush` and returning the
  /// underlying error.
  pub fn flush(w: *Writer) Error!void { unreachable; }
};
