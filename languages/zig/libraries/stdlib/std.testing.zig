const std = @import("std");

/// Assertions, temporary directories and helpers for Zig tests. Propagate assertion failures with `try`.
pub const testing = struct {

  /// Provides deterministic randomness in unit tests.
  /// Initialized on startup. Read-only after that.
  pub var random_seed: u32 = 0;

  /// Use `std.testing.failing_allocator` from `std.testing`. Defined as `failing_allocator_instance.allocator()`.
  pub const failing_allocator = failing_allocator_instance.allocator();

  /// Use `std.testing.allocator_instance` from `std.testing`. Defined as `undefined`.
  pub var allocator_instance: std.heap.SafeAllocator = undefined;

  /// Use `std.testing.allocator` from `std.testing`. Defined as `if (builtin.is_test) allocator_instance.allocator() else @compileError("not testing")`.
  pub const allocator = if (builtin.is_test) allocator_instance.allocator() else @compileError("not testing");

  /// Use `std.testing.io_instance` from `std.testing`. Defined as `undefined`.
  pub var io_instance: Io.Threaded = undefined;

  /// Use `std.testing.io` from `std.testing`. Defined as `if (builtin.is_test) io_instance.io() else @compileError("not testing")`.
  pub const io = if (builtin.is_test) io_instance.io() else @compileError("not testing");

  /// Use `std.testing.environ` from `std.testing`. Defined as `if (builtin.is_test) undefined else @compileError("not testing")`.
  pub var environ: Environ = if (builtin.is_test) undefined else @compileError("not testing");

  /// TODO https://github.com/ziglang/zig/issues/5738
  pub var log_level = std.log.Level.warn;

  /// Use `std.testing.backend_can_print` from `std.testing`. See `testing.zig` for the target-specific definition.
  pub const backend_can_print = undefined;

  /// Helper function for printing test failure information.
  pub fn failPrint(comptime fmt: []const u8, args: anytype) void { unreachable; }

  /// This function is intended to be used only in tests. When the two values are not
  /// equal, prints diagnostics to stderr to show exactly how they are not equal,
  /// then returns a test failure error.
  /// `actual` and `expected` are coerced to a common type using peer type resolution.
  pub fn expectEqual(expected: anytype, actual: anytype) !void { unreachable; }

  /// This function is intended to be used only in tests. When the actual value is
  /// not approximately equal to the expected value, prints diagnostics to stderr
  /// to show exactly how they are not equal, then returns a test failure error.
  /// See `math.approxEqAbs` for more information on the tolerance parameter.
  /// The types must be floating-point.
  /// `actual` and `expected` are coerced to a common type using peer type resolution.
  pub fn expectApproxEqAbs(expected: anytype, actual: anytype, tolerance: anytype) !void { unreachable; }

  /// This function is intended to be used only in tests. When the actual value is
  /// not approximately equal to the expected value, prints diagnostics to stderr
  /// to show exactly how they are not equal, then returns a test failure error.
  /// See `math.approxEqRel` for more information on the tolerance parameter.
  /// The types must be floating-point.
  /// `actual` and `expected` are coerced to a common type using peer type resolution.
  pub fn expectApproxEqRel(expected: anytype, actual: anytype, tolerance: anytype) !void { unreachable; }

  /// This function is intended to be used only in tests. When the two slices are
  /// not equal, it prints diagnostics to stderr to show exactly how they are not
  /// equal (with the differences highlighted in red), then returns a test
  /// failure error.
  pub fn expectEqualSlices(comptime T: type, expected: []const T, actual: []const T) !void { unreachable; }

  /// This function is intended to be used only in tests. When the two slices or two arrays are not equal,
  /// or their sentinel (if any) are not the same, it prints diagnostics to stderr to show exactly how
  /// they are not equal (with the differences highlighted in red), then returns a test failure error.
  /// It partially depends on `expectEquaSlices` for printing diagnostics.
  pub fn expectEqualSentinel(comptime T: type, comptime sentinel: T, expected: [:sentinel]const T, actual: [:sentinel]const T) !void { unreachable; }

  /// This function is intended to be used only in tests.
  /// When `ok` is false, returns a test failure error.
  pub fn expect(ok: bool) !void { unreachable; }

  /// The `std.testing.TmpDir` struct in `std.testing`.
  pub const TmpDir = struct {

    /// Field of `std.testing.TmpDir` with type `Io.Dir`.
    dir: Io.Dir,

    /// Field of `std.testing.TmpDir` with type `Io.Dir`.
    parent_dir: Io.Dir,

    /// Field of `std.testing.TmpDir` with type `[sub_path_len]u8`.
    sub_path: [sub_path_len]u8,

    /// Deprecated.
    pub const parent_dir_path: []const u8 = ".zig-cache" ++ std.fs.path.sep_str ++ "tmp";

    /// Call `std.testing.TmpDir.cleanup(self: *TmpDir)`. The result type is `void`.
    pub fn cleanup(self: *TmpDir) void { unreachable; }
  };

  /// Create a temporary directory for a test. Use `defer tmp.cleanup();` to close and remove it.
  pub fn tmpDir(opts: Io.Dir.OpenOptions) TmpDir { unreachable; }

  /// This function is intended to be used only in tests. When `actual_error_union` is not
  /// `expected_error`, it prints diagnostics to stderr, then returns a test failure error.
  pub fn expectError(expected_error: anyerror, actual_error_union: anytype) !void { unreachable; }

  /// This function is intended to be used only in tests. When the formatted result of the template
  /// and its arguments does not equal the expected text, it prints diagnostics to stderr to show how
  /// they are not equal, then returns an error. It depends on `expectEqualStrings` for printing
  /// diagnostics.
  pub fn expectFmt(expected: []const u8, comptime template: []const u8, args: anytype) !void { unreachable; }

  /// it prints diagnostics to stderr to show how they are not equal, then returns an error.
  pub fn expectEqualStrings(expected: []const u8, actual: []const u8) !void { unreachable; }

  /// This function is intended to be used only in test. When the start of `actual` and `expected_starts_with`
  /// are not equal, it prints diagnostics to stderr to show how they are not equal, then returns an error.
  pub fn expectStringStartsWith(actual: []const u8, expected_starts_with: []const u8) !void { unreachable; }

  /// This function is intended to be used only in test. When the end of `actual` and `expected_ends_with`
  /// are not equal, it prints diagnostics to stderr to show how they are not equal, then returns an error.
  pub fn expectStringEndsWith(actual: []const u8, expected_ends_with: []const u8) !void { unreachable; }

  /// This function is intended to be used only in tests. When the two values are not
  /// deeply equal, prints diagnostics to stderr to show exactly how they are not equal,
  /// then returns a test failure error.
  /// `actual` and `expected` are coerced to a common type using peer type resolution.
  ///
  /// Deeply equal is defined as follows:
  /// Primitive types are deeply equal if they are equal using `==` operator.
  /// Struct values are deeply equal if their corresponding fields are deeply equal.
  /// Container types(like Array/Slice/Vector) deeply equal when their corresponding elements are deeply equal.
  /// Pointer values are deeply equal if values they point to are deeply equal.
  ///
  /// Note: Self-referential structs are supported (e.g. things like std.SinglyLinkedList)
  /// but may cause infinite recursion or stack overflow when a container has a pointer to itself.
  pub fn expectEqualDeep(expected: anytype, actual: anytype) error{TestExpectedEqual}!void { unreachable; }

  /// Helper function for printing test failure information.
  pub fn failPrintIndicatorLine(source: []const u8, indicator_index: usize) void { unreachable; }

  /// Helper function for printing test failure information.
  pub fn failPrintWithVisibleNewlines(source: []const u8) void { unreachable; }

  /// Helper function for printing test failure information.
  pub fn failPrintLine(line: []const u8) void { unreachable; }

  /// Exhaustively check that allocation failures within `test_fn` are handled without
  /// introducing memory leaks. If used with the `testing.allocator` as the `backing_allocator`,
  /// it will also be able to detect double frees, etc (when runtime safety is enabled).
  ///
  /// The provided `test_fn` must have a `std.mem.Allocator` as its first argument,
  /// and must have a return type of `!void`. Any extra arguments of `test_fn` can
  /// be provided via the `extra_args` tuple.
  ///
  /// Any relevant state shared between runs of `test_fn` *must* be reset within `test_fn`.
  ///
  /// The strategy employed is to:
  /// - Run the test function once to get the total number of allocations.
  /// - Then, iterate and run the function X more times, incrementing
  ///   the failing index each iteration (where X is the total number of
  ///   allocations determined previously)
  ///
  /// Expects that `test_fn` has a deterministic number of memory allocations:
  /// - If an allocation was made to fail during a run of `test_fn`, but `test_fn`
  ///   didn't return `error.OutOfMemory`, then `error.SwallowedOutOfMemoryError`
  ///   is returned from `checkAllAllocationFailures`. You may want to ignore this
  ///   depending on whether or not the code you're testing includes some strategies
  ///   for recovering from `error.OutOfMemory`.
  /// - If a run of `test_fn` with an expected allocation failure executes without
  ///   an allocation failure being induced, then `error.NondeterministicMemoryUsage`
  ///   is returned. This error means that there are allocation points that won't be
  ///   tested by the strategy this function employs (that is, there are sometimes more
  ///   points of allocation than the initial run of `test_fn` detects).
  ///
  /// ---
  ///
  /// Here's an example using a simple test case that will cause a leak when the
  /// allocation of `bar` fails (but will pass normally):
  ///
  /// ```zig
  /// test {
  ///     const length: usize = 10;
  ///     const allocator = std.testing.allocator;
  ///     var foo = try allocator.alloc(u8, length);
  ///     var bar = try allocator.alloc(u8, length);
  ///
  ///     allocator.free(foo);
  ///     allocator.free(bar);
  /// }
  /// ```
  ///
  /// The test case can be converted to something that this function can use by
  /// doing:
  ///
  /// ```zig
  /// fn testImpl(allocator: std.mem.Allocator, length: usize) !void {
  ///     var foo = try allocator.alloc(u8, length);
  ///     var bar = try allocator.alloc(u8, length);
  ///
  ///     allocator.free(foo);
  ///     allocator.free(bar);
  /// }
  ///
  /// test {
  ///     const length: usize = 10;
  ///     const allocator = std.testing.allocator;
  ///     try std.testing.checkAllAllocationFailures(allocator, testImpl, .{length});
  /// }
  /// ```
  ///
  /// Running this test will show that `foo` is leaked when the allocation of
  /// `bar` fails. The simplest fix, in this case, would be to use defer like so:
  ///
  /// ```zig
  /// fn testImpl(allocator: std.mem.Allocator, length: usize) !void {
  ///     var foo = try allocator.alloc(u8, length);
  ///     defer allocator.free(foo);
  ///     var bar = try allocator.alloc(u8, length);
  ///     defer allocator.free(bar);
  /// }
  /// ```
  pub fn checkAllAllocationFailures(backing_allocator: std.mem.Allocator, comptime test_fn: anytype, extra_args: CheckAllAllocationFailuresExtraArgs(@TypeOf(test_fn))) !void { unreachable; }

  /// Given a type, references all the declarations inside, so that the semantic analyzer sees them.
  pub fn refAllDecls(comptime T: type) void { unreachable; }

  /// The `std.testing.FuzzInputOptions` struct in `std.testing`.
  pub const FuzzInputOptions = struct {

    /// Field of `std.testing.FuzzInputOptions` with type `[]const []const u8`. Defaults to `&.{}`.
    corpus: []const []const u8,
  };

  /// Inline to avoid coverage instrumentation.
  pub fn fuzz(context: anytype, comptime testOne: fn (context: @TypeOf(context), smith: *Smith) anyerror!void, options: FuzzInputOptions) anyerror!void { unreachable; }

  /// A `Io.Reader` that writes a predetermined list of buffers during `stream`.
  pub const Reader = struct {

    /// Field of `std.testing.Reader` with type `[]const Call`.
    calls: []const Call,

    /// Field of `std.testing.Reader` with type `Io.Reader`.
    interface: Io.Reader,

    /// Field of `std.testing.Reader` with type `usize`.
    next_call_index: usize,

    /// Field of `std.testing.Reader` with type `usize`.
    next_offset: usize,

    /// Further reduces how many bytes are written in each `stream` call.
    artificial_limit: Io.Limit,

    /// The `std.testing.Reader.Call` struct in `std.testing.Reader`.
    pub const Call = struct {

      /// Field of `std.testing.Reader.Call` with type `[]const u8`.
      buffer: []const u8,
    };

    /// Call `std.testing.Reader.init(buffer: []u8, calls: []const Call)`. The result type is `Reader`.
    pub fn init(buffer: []u8, calls: []const Call) Reader { unreachable; }
  };

  /// A `Io.Reader` that gets its data from another `Io.Reader`, and always
  /// writes to its own buffer (and returns 0) during `stream` and `readVec`.
  /// Note: zero length buffers are not supported.
  pub const ReaderIndirect = struct {

    /// Field of `std.testing.ReaderIndirect` with type `*Io.Reader`.
    in: *Io.Reader,

    /// Field of `std.testing.ReaderIndirect` with type `Io.Reader`.
    interface: Io.Reader,

    /// Call `std.testing.ReaderIndirect.init(in: *Io.Reader, buffer: []u8)`. The result type is `ReaderIndirect`.
    pub fn init(in: *Io.Reader, buffer: []u8) ReaderIndirect { unreachable; }
  };

  /// A `Io.Writer` that writes its data to another `Io.Writer`, and only
  /// writes new data to its own buffer during `drain`.
  /// Note: zero length buffers are not supported.
  pub const WriterIndirect = struct {

    /// Field of `std.testing.WriterIndirect` with type `*Io.Writer`.
    out: *Io.Writer,

    /// Field of `std.testing.WriterIndirect` with type `Io.Writer`.
    interface: Io.Writer,

    /// Call `std.testing.WriterIndirect.init(out: *Io.Writer, buffer: []u8)`. The result type is `WriterIndirect`.
    pub fn init(out: *Io.Writer, buffer: []u8) WriterIndirect { unreachable; }
  };
};
