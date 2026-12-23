const std = @import("std");

/// Access `std.Random.RomuTrio` after `const std = @import("std");`.
pub const RomuTrio = struct {

  /// Call `std.Random.RomuTrio.init(init_s: u64)`. The result type is `RomuTrio`.
  pub fn init(init_s: u64) RomuTrio { unreachable; }

  /// Call `std.Random.RomuTrio.random(self: *RomuTrio)`. The result type is `std.Random`.
  pub fn random(self: *RomuTrio) std.Random { unreachable; }

  /// Call `std.Random.RomuTrio.seedWithBuf(self: *RomuTrio, buf: [24]u8)`. The result type is `void`.
  pub fn seedWithBuf(self: *RomuTrio, buf: [24]u8) void { unreachable; }

  /// Call `std.Random.RomuTrio.seed(self: *RomuTrio, init_s: u64)`. The result type is `void`.
  pub fn seed(self: *RomuTrio, init_s: u64) void { unreachable; }

  /// Call `std.Random.RomuTrio.fill(self: *RomuTrio, buf: []u8)`. The result type is `void`.
  pub fn fill(self: *RomuTrio, buf: []u8) void { unreachable; }
};
