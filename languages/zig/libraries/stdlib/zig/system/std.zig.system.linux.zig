const std = @import("std");

/// Access `std.zig.system.linux` after `const std = @import("std");`.
pub const linux = struct {

  /// Call `std.zig.system.linux.detectNativeCpuAndFeatures(io: Io)`. The result type is `?Target.Cpu`.
  pub fn detectNativeCpuAndFeatures(io: Io) ?Target.Cpu { unreachable; }
};
