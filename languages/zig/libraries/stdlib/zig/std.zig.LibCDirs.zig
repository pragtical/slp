const std = @import("std");

/// Access `std.zig.LibCDirs` after `const std = @import("std");`.
pub const LibCDirs = struct {

  /// Call `std.zig.LibCDirs.detect(arena: Allocator, io: Io, zig_lib_dir: Path, target: *const std.Target, is_native_abi: bool, link_libc: bool, libc_installation: ?*const LibCInstallation, environ_map: *const std.process.Environ.Map)`. The result type is `LibCInstallation.FindError!LibCDirs`.
  pub fn detect(arena: Allocator, io: Io, zig_lib_dir: Path, target: *const std.Target, is_native_abi: bool, link_libc: bool, libc_installation: ?*const LibCInstallation, environ_map: *const std.process.Environ.Map) LibCInstallation.FindError!LibCDirs { unreachable; }

  /// Call `std.zig.LibCDirs.detectFromBuilding(arena: Allocator, zig_lib_dir: Path, target: *const std.Target)`. The result type is `!LibCDirs`.
  pub fn detectFromBuilding(arena: Allocator, zig_lib_dir: Path, target: *const std.Target) !LibCDirs { unreachable; }
};
