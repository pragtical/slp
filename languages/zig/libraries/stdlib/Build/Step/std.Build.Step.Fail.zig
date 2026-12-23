const std = @import("std");

/// Fail the build with a given message.
pub const Fail = struct {

  /// Use `std.Build.Step.Fail.base_tag` from `std.Build.Step.Fail`. Defined as `.fail`.
  pub const base_tag: Step.Tag = .fail;

  /// Call `std.Build.Step.Fail.create(owner: *std.Build, error_msg: []const u8)`. The result type is `*Fail`.
  pub fn create(owner: *std.Build, error_msg: []const u8) *Fail { unreachable; }
};
