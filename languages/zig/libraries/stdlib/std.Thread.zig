const std = @import("std");

/// This struct represents a kernel thread.
pub const Thread = struct {

  /// Use `std.Thread.use_pthreads` from `std.Thread`. Defined as `native_os != .windows and native_os != .wasi and builtin.link_libc`.
  pub const use_pthreads = native_os != .windows and native_os != .wasi and builtin.link_libc;

  /// Use `std.Thread.max_name_len` from `std.Thread`. See `Thread.zig` for the target-specific definition.
  pub const max_name_len = undefined;

  /// Use `std.Thread.SetNameError` from `std.Thread`. See `Thread.zig` for the target-specific definition.
  pub const SetNameError = undefined;

  /// Call `std.Thread.setName(self: Thread, io: Io, name: []const u8)`. The result type is `SetNameError!void`.
  pub fn setName(self: Thread, io: Io, name: []const u8) SetNameError!void { unreachable; }

  /// Use `std.Thread.GetNameError` from `std.Thread`. See `Thread.zig` for the target-specific definition.
  pub const GetNameError = undefined;

  /// On Windows, the result is encoded as [WTF-8](https://wtf-8.codeberg.page/).
  /// On other platforms, the result is an opaque sequence of bytes with no particular encoding.
  pub fn getName(self: Thread, buffer_ptr: *[max_name_len:0]u8) GetNameError!?[]const u8 { unreachable; }

  /// Represents an ID per thread guaranteed to be unique only within a process.
  pub const Id = undefined;

  /// Returns the platform ID of the callers thread.
  /// Attempts to use thread locals and avoid syscalls when possible.
  pub fn getCurrentId() Id { unreachable; }

  /// Use `std.Thread.CpuCountError` from `std.Thread`. See `Thread.zig` for the target-specific definition.
  pub const CpuCountError = undefined;

  /// Returns the platforms view on the number of logical CPU cores available.
  ///
  /// Returned value guaranteed to be >= 1.
  pub fn getCpuCount() CpuCountError!usize { unreachable; }

  /// Configuration options for hints on how to spawn threads.
  pub const SpawnConfig = struct {

    /// Size in bytes of the Thread's stack
    stack_size: usize,

    /// The allocator to be used to allocate memory for the to-be-spawned thread
    allocator: ?std.mem.Allocator,

    /// Use `std.Thread.SpawnConfig.default_stack_size` from `std.Thread.SpawnConfig`. Defined as `16 * 1024 * 1024`.
    pub const default_stack_size = 16 * 1024 * 1024;
  };

  /// Use `std.Thread.SpawnError` from `std.Thread`. See `Thread.zig` for the target-specific definition.
  pub const SpawnError = undefined;

  /// Spawns a new thread which executes `function` using `args` and returns a handle to the spawned thread.
  /// `config` can be used as hints to the platform for how to spawn and execute the `function`.
  /// The caller must eventually either call `join()` to wait for the thread to finish and free its resources
  /// or call `detach()` to excuse the caller from calling `join()` and have the thread clean up its resources on completion.
  pub fn spawn(config: SpawnConfig, comptime function: anytype, args: anytype) SpawnError!Thread { unreachable; }

  /// Represents a kernel thread handle.
  /// May be an integer or a pointer depending on the platform.
  pub const Handle = Impl.ThreadHandle;

  /// Returns the handle of this thread
  pub fn getHandle(self: Thread) Handle { unreachable; }

  /// Release the obligation of the caller to call `join()` and have the thread clean up its own resources on completion.
  /// Once called, this consumes the Thread object and invoking any other functions on it is considered undefined behavior.
  pub fn detach(self: Thread) void { unreachable; }

  /// Waits for the thread to complete, then deallocates any resources created on `spawn()`.
  /// Once called, this consumes the Thread object and invoking any other functions on it is considered undefined behavior.
  pub fn join(self: Thread) void { unreachable; }

  /// Use `std.Thread.YieldError` from `std.Thread`. See `Thread.zig` for the target-specific definition.
  pub const YieldError = undefined;

  /// Yields the current thread potentially allowing other threads to run.
  pub fn yield() YieldError!void { unreachable; }

  /// Configures the per-thread alternative signal stack requested by `std.options.signal_stack_size`.
  pub fn maybeAttachSignalStack() void { unreachable; }
};
