const std = @import("std");

/// Access `std.zig.system.NativePaths` after `const std = @import("std");`.
pub const NativePaths = struct {

  /// Call `std.zig.system.NativePaths.detect(arena: Allocator, io: Io, native_target: *const std.Target, environ_map: *const process.Environ.Map)`. The result type is `!NativePaths`.
  pub fn detect(arena: Allocator, io: Io, native_target: *const std.Target, environ_map: *const process.Environ.Map) !NativePaths { unreachable; }

  /// Call `std.zig.system.NativePaths.addIncludeDir(self: *NativePaths, s: []const u8)`. The result type is `!void`.
  pub fn addIncludeDir(self: *NativePaths, s: []const u8) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addIncludeDirFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype)`. The result type is `!void`.
  pub fn addIncludeDirFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addLibDir(self: *NativePaths, s: []const u8)`. The result type is `!void`.
  pub fn addLibDir(self: *NativePaths, s: []const u8) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addLibDirFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype)`. The result type is `!void`.
  pub fn addLibDirFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addWarning(self: *NativePaths, s: []const u8)`. The result type is `!void`.
  pub fn addWarning(self: *NativePaths, s: []const u8) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addFrameworkDir(self: *NativePaths, s: []const u8)`. The result type is `!void`.
  pub fn addFrameworkDir(self: *NativePaths, s: []const u8) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addFrameworkDirFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype)`. The result type is `!void`.
  pub fn addFrameworkDirFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addWarningFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype)`. The result type is `!void`.
  pub fn addWarningFmt(self: *NativePaths, comptime fmt: []const u8, args: anytype) !void { unreachable; }

  /// Call `std.zig.system.NativePaths.addRPath(self: *NativePaths, s: []const u8)`. The result type is `!void`.
  pub fn addRPath(self: *NativePaths, s: []const u8) !void { unreachable; }
};
