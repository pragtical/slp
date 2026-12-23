const std = @import("std");

/// Access `std.Build.Step.FindProgram` after `const std = @import("std");`.
pub const FindProgram = struct {

  /// Use `std.Build.Step.FindProgram.base_tag` from `std.Build.Step.FindProgram`. Defined as `.find_program`.
  pub const base_tag: Step.Tag = .find_program;

  /// The `std.Build.Step.FindProgram.Options` struct in `std.Build.Step.FindProgram`.
  pub const Options = struct {

    /// Field of `std.Build.Step.FindProgram.Options` with type `[]const []const u8`.
    names: []const []const u8,
  };

  /// Call `std.Build.Step.FindProgram.create(owner: *std.Build, options: Options)`. The result type is `*FindProgram`.
  pub fn create(owner: *std.Build, options: Options) *FindProgram { unreachable; }
};
