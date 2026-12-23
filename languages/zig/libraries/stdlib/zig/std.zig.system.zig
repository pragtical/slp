const std = @import("std");

/// Access `std.zig.system` after `const std = @import("std");`.
pub const system = struct {

  /// The `std.zig.system.Executor` union in `std.zig.system`.
  pub const Executor = union {

    /// Use `.native` when a `std.zig.system.Executor` value is expected.
    native,

    /// Use `.rosetta` when a `std.zig.system.Executor` value is expected.
    rosetta,

    /// Use `.qemu` when a `std.zig.system.Executor` value is expected.
    qemu,

    /// Use `.wine` when a `std.zig.system.Executor` value is expected.
    wine,

    /// Use `.wasmtime` when a `std.zig.system.Executor` value is expected.
    wasmtime,

    /// Use `.darling` when a `std.zig.system.Executor` value is expected.
    darling,

    /// Use `.bad_dl` when a `std.zig.system.Executor` value is expected.
    bad_dl,

    /// Use `.bad_os_or_cpu` when a `std.zig.system.Executor` value is expected.
    bad_os_or_cpu,
  };

  /// The `std.zig.system.GetExternalExecutorOptions` struct in `std.zig.system`.
  pub const GetExternalExecutorOptions = struct {

    /// Field of `std.zig.system.GetExternalExecutorOptions` with type `std.Target.Cpu.Arch`.
    host_cpu_arch: std.Target.Cpu.Arch,

    /// Field of `std.zig.system.GetExternalExecutorOptions` with type `std.Target.Os.Tag`.
    host_os_tag: std.Target.Os.Tag,

    /// Field of `std.zig.system.GetExternalExecutorOptions` with type `bool`. Defaults to `false`.
    qemu_fixes_dl: bool,

    /// Field of `std.zig.system.GetExternalExecutorOptions` with type `std.lang.LinkMode`.
    link_mode: std.lang.LinkMode,

    /// Field of `std.zig.system.GetExternalExecutorOptions` with type `bool`.
    link_libc: bool,
  };

  /// Return whether or not the given host is capable of running executables of
  /// the other target.
  pub fn getExternalExecutor(io: Io, candidate: *const std.Target, options: GetExternalExecutorOptions) Executor { unreachable; }

  /// Use `std.zig.system.DetectError` from `std.zig.system`. See `system.zig` for the target-specific definition.
  pub const DetectError = undefined;

  /// Given a `Target.Query`, which specifies in detail which parts of the
  /// target should be detected natively, which should be standard or default,
  /// and which are provided explicitly, this function resolves the native
  /// components by detecting the native system, and then resolves
  /// standard/default parts relative to that.
  pub fn resolveTargetQuery(io: Io, query: Target.Query) DetectError!Target { unreachable; }

  /// Use `std.zig.system.AbiAndDynamicLinkerFromFileError` from `std.zig.system`. See `system.zig` for the target-specific definition.
  pub const AbiAndDynamicLinkerFromFileError = undefined;
};
