const std = @import("std");

/// Access `std.process.Child` after `const std = @import("std");`.
pub const Child = struct {

  /// Use `std.process.Child.Id` from `std.process.Child`. See `Child.zig` for the target-specific definition.
  pub const Id = undefined;

  /// The `std.process.Child.ResourceUsageStatistics` struct in `std.process.Child`.
  pub const ResourceUsageStatistics = struct {

    /// Field of `std.process.Child.ResourceUsageStatistics` with type `@TypeOf(rusage_init)`. Defaults to `rusage_init`.
    rusage: @TypeOf(rusage_init),

    /// Returns the peak resident set size of the child process, in bytes,
    /// if available.
    pub fn getMaxRss(rus: ResourceUsageStatistics) ?usize { unreachable; }
  };

  /// The `std.process.Child.Term` union in `std.process.Child`.
  pub const Term = union {

    /// Use `.exited` when a `std.process.Child.Term` value is expected.
    exited,

    /// Use `.signal` when a `std.process.Child.Term` value is expected.
    signal,

    /// Use `.stopped` when a `std.process.Child.Term` value is expected.
    stopped,

    /// Use `.unknown` when a `std.process.Child.Term` value is expected.
    unknown,

    /// Call `std.process.Child.Term.success(t: Term)`. The result type is `bool`.
    pub fn success(t: Term) bool { unreachable; }

    /// Call `std.process.Child.Term.format(t: Term, w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
    pub fn format(t: Term, w: *Io.Writer) Io.Writer.Error!void { unreachable; }
  };

  /// The `std.process.Child.Cwd` union in `std.process.Child`.
  pub const Cwd = union {

    /// CWD of the child is the same as the current CWD.
    inherit,

    /// On POSIX systems, `fchdir` is called after `fork` using this handle.
    /// On Windows, the path is inferred from the provided handle and that path is used when calling `CreateProcessW`.
    dir,

    /// On POSIX systems, `chdir` is called after `fork` using this path.
    /// On Windows, this path is used when calling `CreateProcessW`.
    path,
  };

  /// Requests for the operating system to forcibly terminate the child process,
  /// then blocks until it terminates, then cleans up all resources.
  ///
  /// Idempotent and does nothing after `wait` returns.
  ///
  /// Uncancelable. Ignores unexpected errors from the operating system.
  pub fn kill(child: *Child, io: Io) void { unreachable; }

  /// Use `std.process.Child.WaitError` from `std.process.Child`. See `Child.zig` for the target-specific definition.
  pub const WaitError = undefined;

  /// Blocks until child process terminates and then cleans up all resources.
  pub fn wait(child: *Child, io: Io) WaitError!Term { unreachable; }
};
