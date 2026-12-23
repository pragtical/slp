const std = @import("std");

/// Access `std.zig.system.freebsd` after `const std = @import("std");`.
pub const freebsd = struct {

  /// Call `std.zig.system.freebsd.detectNativeCpuAndFeatures()`. The result type is `?std.Target.Cpu`.
  pub fn detectNativeCpuAndFeatures() ?std.Target.Cpu { unreachable; }
};
