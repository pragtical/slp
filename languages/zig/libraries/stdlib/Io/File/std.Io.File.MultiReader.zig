const std = @import("std");

/// Concurrently read from multiple file streams, eliminating risk of
/// deadlocking.
pub const MultiReader = struct {

  /// The `std.Io.File.MultiReader.Context` struct in `std.Io.File.MultiReader`.
  pub const Context = struct {

    /// Field of `std.Io.File.MultiReader.Context` with type `*MultiReader`.
    mr: *MultiReader,

    /// Field of `std.Io.File.MultiReader.Context` with type `File.Reader`.
    fr: File.Reader,

    /// Field of `std.Io.File.MultiReader.Context` with type `[1][]u8`.
    vec: [1][]u8,

    /// Field of `std.Io.File.MultiReader.Context` with type `?Error`.
    err: ?Error,
  };

  /// Use `std.Io.File.MultiReader.Error` from `std.Io.File.MultiReader`. Defined as `UnendingError || error{EndOfStream}`.
  pub const Error = UnendingError || error{EndOfStream};

  /// Use `std.Io.File.MultiReader.UnendingError` from `std.Io.File.MultiReader`. Defined as `Allocator.Error || File.Reader.Error || Io.ConcurrentError`.
  pub const UnendingError = Allocator.Error || File.Reader.Error || Io.ConcurrentError;

  /// Trailing:
  /// * `contexts: [len]Context`
  /// * `storage: [len]Io.Operation.Storage`
  pub const Streams = struct {

    /// Field of `std.Io.File.MultiReader.Streams` with type `u32`.
    len: u32,

    /// Call `std.Io.File.MultiReader.Streams.contexts(s: *Streams)`. The result type is `[]Context`.
    pub fn contexts(s: *Streams) []Context { unreachable; }

    /// Call `std.Io.File.MultiReader.Streams.storage(s: *Streams)`. The result type is `[]Io.Operation.Storage`.
    pub fn storage(s: *Streams) []Io.Operation.Storage { unreachable; }
  };

  /// Call `std.Io.File.MultiReader.Buffer(comptime n: usize)`. The result type is `type`.
  pub fn Buffer(comptime n: usize) type { unreachable; }

  /// See `Streams.Buffer` for convenience API to obtain the `streams` parameter.
  pub fn init(mr: *MultiReader, gpa: Allocator, io: Io, streams: *Streams, files: []const File) void { unreachable; }

  /// Call `std.Io.File.MultiReader.deinit(mr: *MultiReader)`. The result type is `void`.
  pub fn deinit(mr: *MultiReader) void { unreachable; }

  /// Call `std.Io.File.MultiReader.fileReader(mr: *MultiReader, index: usize)`. The result type is `*File.Reader`.
  pub fn fileReader(mr: *MultiReader, index: usize) *File.Reader { unreachable; }

  /// Call `std.Io.File.MultiReader.reader(mr: *MultiReader, index: usize)`. The result type is `*Io.Reader`.
  pub fn reader(mr: *MultiReader, index: usize) *Io.Reader { unreachable; }

  /// Checks for errors in all streams, prioritizing `error.Canceled` if it
  /// occurred anywhere, and ignoring `error.EndOfStream`.
  pub fn checkAnyError(mr: *const MultiReader) UnendingError!void { unreachable; }

  /// Call `std.Io.File.MultiReader.toOwnedSlice(mr: *MultiReader, index: usize)`. The result type is `Allocator.Error![]u8`.
  pub fn toOwnedSlice(mr: *MultiReader, index: usize) Allocator.Error![]u8 { unreachable; }

  /// Use `std.Io.File.MultiReader.FillError` from `std.Io.File.MultiReader`. See `MultiReader.zig` for the target-specific definition.
  pub const FillError = undefined;

  /// Wait until at least one stream receives more data.
  pub fn fill(mr: *MultiReader, unused_capacity: usize, timeout: Io.Timeout) FillError!void { unreachable; }

  /// Wait until all streams fail or reach the end.
  pub fn fillRemaining(mr: *MultiReader, timeout: Io.Timeout) Io.Batch.AwaitConcurrentError!void { unreachable; }
};
