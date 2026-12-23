const std = @import("std");

/// ISAAC64 - http://www.burtleburtle.net/bob/rand/isaacafa.html
///
/// Follows the general idea of the implementation from here with a few shortcuts.
/// https://doc.rust-lang.org/rand/src/rand/prng/isaac64.rs.html
pub const Isaac64 = struct {

  /// Call `std.Random.Isaac64.init(init_s: u64)`. The result type is `Isaac64`.
  pub fn init(init_s: u64) Isaac64 { unreachable; }

  /// Call `std.Random.Isaac64.random(self: *Isaac64)`. The result type is `std.Random`.
  pub fn random(self: *Isaac64) std.Random { unreachable; }

  /// Call `std.Random.Isaac64.fill(self: *Isaac64, buf: []u8)`. The result type is `void`.
  pub fn fill(self: *Isaac64, buf: []u8) void { unreachable; }
};
