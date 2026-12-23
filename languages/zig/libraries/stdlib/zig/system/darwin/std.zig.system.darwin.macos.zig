const std = @import("std");

/// Access `std.zig.system.darwin.macos` after `const std = @import("std");`.
pub const macos = struct {

  /// Detect macOS version.
  /// `target_os` is not modified in case of error.
  pub fn detect(io: Io, target_os: *Target.Os) !void { unreachable; }

  /// Call `std.zig.system.darwin.macos.detectNativeCpuAndFeatures()`. The result type is `?Target.Cpu`.
  pub fn detectNativeCpuAndFeatures() ?Target.Cpu { unreachable; }
};
