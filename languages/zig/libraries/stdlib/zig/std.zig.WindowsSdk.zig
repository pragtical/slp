const std = @import("std");

/// Access `std.zig.WindowsSdk` after `const std = @import("std");`.
pub const WindowsSdk = struct {

  /// Find path and version of Windows 10 SDK and Windows 8.1 SDK, and find path to MSVC's `lib/` directory.
  /// Caller owns the result's fields.
  /// Returns memory allocated by `gpa`
  pub fn find(gpa: Allocator, io: Io, arch: std.Target.Cpu.Arch, environ_map: *const Environ.Map) error{ OutOfMemory, NotFound, PathTooLong }!WindowsSdk { unreachable; }

  /// Call `std.zig.WindowsSdk.free(sdk: WindowsSdk, gpa: Allocator)`. The result type is `void`.
  pub fn free(sdk: WindowsSdk, gpa: Allocator) void { unreachable; }

  /// The `std.zig.WindowsSdk.Installation` struct in `std.zig.WindowsSdk`.
  pub const Installation = struct {

    /// Field of `std.zig.WindowsSdk.Installation` with type `[]const u8`.
    path: []const u8,

    /// Field of `std.zig.WindowsSdk.Installation` with type `[]const u8`.
    version: []const u8,
  };
};
