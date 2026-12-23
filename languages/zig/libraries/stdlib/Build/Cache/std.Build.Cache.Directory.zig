const std = @import("std");

/// Access `std.Build.Cache.Directory` after `const std = @import("std");`.
pub const Directory = struct {

  /// Call `std.Build.Cache.Directory.clone(d: Directory, arena: Allocator)`. The result type is `Allocator.Error!Directory`.
  pub fn clone(d: Directory, arena: Allocator) Allocator.Error!Directory { unreachable; }

  /// Call `std.Build.Cache.Directory.cwd()`. The result type is `Directory`.
  pub fn cwd() Directory { unreachable; }

  /// Call `std.Build.Cache.Directory.join(self: Directory, allocator: Allocator, paths: []const []const u8)`. The result type is `![]u8`.
  pub fn join(self: Directory, allocator: Allocator, paths: []const []const u8) ![]u8 { unreachable; }

  /// Call `std.Build.Cache.Directory.joinZ(self: Directory, allocator: Allocator, paths: []const []const u8)`. The result type is `![:0]u8`.
  pub fn joinZ(self: Directory, allocator: Allocator, paths: []const []const u8) ![:0]u8 { unreachable; }

  /// Whether or not the handle should be closed, or the path should be freed
  /// is determined by usage, however this function is provided for convenience
  /// if it happens to be what the caller needs.
  pub fn closeAndFree(self: *Directory, gpa: Allocator, io: Io) void { unreachable; }

  /// Call `std.Build.Cache.Directory.format(self: Directory, writer: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
  pub fn format(self: Directory, writer: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }

  /// Call `std.Build.Cache.Directory.eql(self: Directory, other: Directory)`. The result type is `bool`.
  pub fn eql(self: Directory, other: Directory) bool { unreachable; }
};
