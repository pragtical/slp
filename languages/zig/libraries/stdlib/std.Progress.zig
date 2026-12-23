const std = @import("std");

/// This API is non-allocating, non-fallible, thread-safe, and lock-free.
pub const Progress = struct {

  /// The `std.Progress.Status` enum in `std.Progress`.
  pub const Status = enum {

    /// Indicates the application is progressing towards completion of a task.
    /// Unless the application is interactive, this is the only status the
    /// program will ever have!
    working,

    /// The application has completed an operation, and is now waiting for user
    /// input rather than calling exit(0).
    success,

    /// The application encountered an error, and is now waiting for user input
    /// rather than calling exit(1).
    failure,

    /// The application encountered at least one error, but is still working on
    /// more tasks.
    failure_working,
  };

  /// The `std.Progress.Ipc` struct in `std.Progress`.
  pub const Ipc = struct {

    /// mutex protecting `file` use, only locked by `serializeIpc`
    locked: bool,

    /// when unlocked: whether `file` is defined
    /// when locked: whether `file` does not need to be closed
    valid: bool,

    /// Field of `std.Progress.Ipc` with type `@Int(.unsigned, 32 - 2 - @bitSizeOf(Generation))`. Defaults to `0`.
    unused: @Int(.unsigned, 32 - 2 - @bitSizeOf(Generation)),

    /// Field of `std.Progress.Ipc` with type `Generation`.
    generation: Generation,

    /// Use `std.Progress.Ipc.Slot` from `std.Progress.Ipc`. Defined as `std.math.IntFittingRange(0, ipc_storage_buffer_len - 1)`.
    pub const Slot = std.math.IntFittingRange(0, ipc_storage_buffer_len - 1);

    /// Use `std.Progress.Ipc.Generation` from `std.Progress.Ipc`. Defined as `@Int(.unsigned, 32 - @bitSizeOf(Slot))`.
    pub const Generation = @Int(.unsigned, 32 - @bitSizeOf(Slot));

    /// The `std.Progress.Ipc.Index` struct in `std.Progress.Ipc`.
    pub const Index = struct {

      /// Field of `std.Progress.Ipc.Index` with type `Slot`.
      slot: Slot,

      /// Field of `std.Progress.Ipc.Index` with type `Generation`.
      generation: Generation,
    };
  };

  /// The `std.Progress.TerminalMode` union in `std.Progress`.
  pub const TerminalMode = union {

    /// Use `.off` when a `std.Progress.TerminalMode` value is expected.
    off,

    /// Use `.ansi_escape_codes` when a `std.Progress.TerminalMode` value is expected.
    ansi_escape_codes,

    /// This is not the same as being run on windows because other terminals
    /// exist like MSYS/git-bash.
    windows_api,

    /// The `std.Progress.TerminalMode.WindowsApi` struct in `std.Progress.TerminalMode`.
    pub const WindowsApi = struct {

      /// The output code page of the console.
      code_page: windows.UINT,
    };
  };

  /// Represents one unit of progress. Each node can have children nodes, or
  /// one can use integers with `update`.
  pub const Node = struct {

    /// Field of `std.Progress.Node` with type `OptionalIndex`.
    index: OptionalIndex,

    /// Use `std.Progress.Node.none` from `std.Progress.Node`. Defined as `.{ .index = .none }`.
    pub const none: Node = .{ .index = .none };

    /// Use `std.Progress.Node.max_name_len` from `std.Progress.Node`. Defined as `120`.
    pub const max_name_len = 120;

    /// The `std.Progress.Node.OptionalIndex` enum in `std.Progress.Node`.
    pub const OptionalIndex = enum {

      /// Use `.none` when a `std.Progress.Node.OptionalIndex` value is expected.
      none,

      /// Call `std.Progress.Node.OptionalIndex.unwrap(i: @This())`. The result type is `?Index`.
      pub fn unwrap(i: @This()) ?Index { unreachable; }
    };

    /// Index into `node_storage`.
    pub const Index = enum {

      /// Call `std.Progress.Node.Index.toOptional(i: @This())`. The result type is `OptionalIndex`.
      pub fn toOptional(i: @This()) OptionalIndex { unreachable; }
    };

    /// Create a new child progress node. Thread-safe.
    ///
    /// Passing 0 for `estimated_total_items` means unknown.
    pub fn start(node: Node, name: []const u8, estimated_total_items: usize) Node { unreachable; }

    /// Call `std.Progress.Node.startFmt(node: Node, estimated_total_items: usize, comptime format: []const u8, args: anytype)`. The result type is `Node`.
    pub fn startFmt(node: Node, estimated_total_items: usize, comptime format: []const u8, args: anytype) Node { unreachable; }

    /// This is the same as calling `start` and then `end` on the returned `Node`. Thread-safe.
    pub fn completeOne(n: Node) void { unreachable; }

    /// Thread-safe. Bytes after '0' in `new_name` are ignored.
    pub fn setName(n: Node, new_name: []const u8) void { unreachable; }

    /// Gets the name of this `Node`.
    /// A pointer to this array can later be passed to `setName` to restore the name.
    pub fn getName(n: Node) [max_name_len]u8 { unreachable; }

    /// Thread-safe.
    pub fn setCompletedItems(n: Node, completed_items: usize) void { unreachable; }

    /// Thread-safe. 0 means unknown.
    pub fn setEstimatedTotalItems(n: Node, count: usize) void { unreachable; }

    /// Thread-safe.
    pub fn increaseEstimatedTotalItems(n: Node, count: usize) void { unreachable; }

    /// Finish a started `Node`. Thread-safe.
    pub fn end(n: Node) void { unreachable; }

    /// Used by `std.process.Child`. Thread-safe.
    pub fn setIpcFile(node: Node, expected_io_userdata: ?*anyopaque, file: Io.File) void { unreachable; }

    /// Call `std.Progress.Node.setIpcIndex(node: Node, ipc_index: Ipc.Index)`. The result type is `void`.
    pub fn setIpcIndex(node: Node, ipc_index: Ipc.Index) void { unreachable; }

    /// Not thread-safe.
    pub fn takeIpcIndex(node: Node) ?Ipc.Index { unreachable; }
  };

  /// The `std.Progress.StartFailure` union in `std.Progress`.
  pub const StartFailure = union {

    /// Use `.unstarted` when a `std.Progress.StartFailure` value is expected.
    unstarted,

    /// Use `.spawn_ipc_worker` when a `std.Progress.StartFailure` value is expected.
    spawn_ipc_worker,

    /// Use `.spawn_update_worker` when a `std.Progress.StartFailure` value is expected.
    spawn_update_worker,

    /// Use `.parent_ipc` when a `std.Progress.StartFailure` value is expected.
    parent_ipc,
  };

  /// Use `std.Progress.max_packet_len` from `std.Progress`. See `Progress.zig` for the target-specific definition.
  pub const max_packet_len = undefined;

  /// Use `std.Progress.have_ipc` from `std.Progress`. See `Progress.zig` for the target-specific definition.
  pub const have_ipc = undefined;

  /// Use `std.Progress.ParentFileError` from `std.Progress`. See `Progress.zig` for the target-specific definition.
  pub const ParentFileError = undefined;

  /// The `std.Progress.Options` struct in `std.Progress`.
  pub const Options = struct {

    /// User-provided buffer with static lifetime.
    ///
    /// Used to store the entire write buffer sent to the terminal. Progress output will be truncated if it
    /// cannot fit into this buffer which will look bad but not cause any malfunctions.
    ///
    /// Must be at least 200 bytes.
    draw_buffer: []u8,

    /// How many nanoseconds between writing updates to the terminal.
    refresh_rate_ns: Io.Duration,

    /// How many nanoseconds to keep the output hidden
    initial_delay_ns: Io.Duration,

    /// If provided, causes the progress item to have a denominator.
    /// 0 means unknown.
    estimated_total_items: usize,

    /// Field of `std.Progress.Options` with type `[]const u8`. Defaults to `""`.
    root_name: []const u8,

    /// Field of `std.Progress.Options` with type `bool`. Defaults to `false`.
    disable_printing: bool,
  };

  /// Initializes a global Progress instance.
  ///
  /// Asserts there is only one global Progress instance.
  ///
  /// Call `Node.end` when done.
  ///
  /// If an error occurs, `start_failure` will be populated.
  pub fn start(io: Io, options: Options) Node { unreachable; }

  /// Call `std.Progress.setStatus(new_status: Status)`. The result type is `void`.
  pub fn setStatus(new_status: Status) void { unreachable; }

  /// Call `std.Progress.clearWrittenWithEscapeCodes(file_writer: *Io.File.Writer)`. The result type is `Io.Writer.Error!void`.
  pub fn clearWrittenWithEscapeCodes(file_writer: *Io.File.Writer) Io.Writer.Error!void { unreachable; }
};
