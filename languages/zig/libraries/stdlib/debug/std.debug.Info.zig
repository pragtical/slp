const std = @import("std");

/// Cross-platform abstraction for loading debug information into an in-memory
/// format that supports queries such as "what is the source location of this
/// virtual memory address?"
///
/// Unlike `std.debug.SelfInfo`, this API does not assume the debug information
/// in question happens to match the host CPU architecture, OS, or other target
/// properties.
pub const Info = struct {

  /// Use `std.debug.Info.LoadError` from `std.debug.Info`. See `Info.zig` for the target-specific definition.
  pub const LoadError = undefined;

  /// Call `std.debug.Info.load(gpa: Allocator, io: Io, path: Path, coverage: *Coverage, format: std.Target.ObjectFormat, arch: std.Target.Cpu.Arch)`. The result type is `LoadError!Info`.
  pub fn load(gpa: Allocator, io: Io, path: Path, coverage: *Coverage, format: std.Target.ObjectFormat, arch: std.Target.Cpu.Arch) LoadError!Info { unreachable; }

  /// Call `std.debug.Info.deinit(info: *Info, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(info: *Info, gpa: Allocator) void { unreachable; }

  /// Use `std.debug.Info.ResolveAddressesError` from `std.debug.Info`. Defined as `Coverage.ResolveAddressesDwarfError || error{UnsupportedDebugInfo}`.
  pub const ResolveAddressesError = Coverage.ResolveAddressesDwarfError || error{UnsupportedDebugInfo};

  /// Given an array of virtual memory addresses, sorted ascending, outputs a
  /// corresponding array of source locations.
  pub fn resolveAddresses(info: *Info, gpa: Allocator, io: Io, sorted_pc_addrs: []const u64, output: []SourceLocation) ResolveAddressesError!void { unreachable; }
};
