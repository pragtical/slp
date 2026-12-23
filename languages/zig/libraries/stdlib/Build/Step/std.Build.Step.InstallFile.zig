const std = @import("std");

/// Access `std.Build.Step.InstallFile` after `const std = @import("std");`.
pub const InstallFile = struct {

  /// Use `std.Build.Step.InstallFile.base_tag` from `std.Build.Step.InstallFile`. Defined as `.install_file`.
  pub const base_tag: Step.Tag = .install_file;

  /// Call `std.Build.Step.InstallFile.create(owner: *std.Build, source: LazyPath, dir: InstallDir, dest_rel_path: []const u8)`. The result type is `*InstallFile`.
  pub fn create(owner: *std.Build, source: LazyPath, dir: InstallDir, dest_rel_path: []const u8) *InstallFile { unreachable; }
};
