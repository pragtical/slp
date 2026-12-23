const std = @import("std");

/// Access `std.zig.system.netbsd` after `const std = @import("std");`.
pub const netbsd = struct {

  /// Call `std.zig.system.netbsd.detectNativeCpuAndFeatures()`. The result type is `?std.Target.Cpu`.
  pub fn detectNativeCpuAndFeatures() ?std.Target.Cpu { unreachable; }
};
