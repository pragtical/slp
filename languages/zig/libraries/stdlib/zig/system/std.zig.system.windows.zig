const std = @import("std");

/// Access `std.zig.system.windows` after `const std = @import("std");`.
pub const windows = struct {

  /// Returns the highest known WindowsVersion deduced from reported runtime information.
  /// Discards information about in-between versions we don't differentiate.
  pub fn detectRuntimeVersion() WindowsVersion { unreachable; }

  /// Call `std.zig.system.windows.detectNativeCpuAndFeatures()`. The result type is `?Target.Cpu`.
  pub fn detectNativeCpuAndFeatures() ?Target.Cpu { unreachable; }
};
