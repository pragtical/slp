const std = @import("std");

/// Access `std.zig.system.openbsd` after `const std = @import("std");`.
pub const openbsd = struct {

  /// Call `std.zig.system.openbsd.detectNativeCpuAndFeatures()`. The result type is `?std.Target.Cpu`.
  pub fn detectNativeCpuAndFeatures() ?std.Target.Cpu { unreachable; }
};
