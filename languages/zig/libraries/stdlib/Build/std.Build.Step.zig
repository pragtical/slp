const std = @import("std");

/// Access `std.Build.Step` after `const std = @import("std");`.
pub const Step = struct {

  /// Use `std.Build.Step.Tag` from `std.Build.Step`. Defined as `Configuration.Step.Tag`.
  pub const Tag = Configuration.Step.Tag;

  /// Call `std.Build.Step.Type(comptime tag: Tag)`. The result type is `type`.
  pub fn Type(comptime tag: Tag) type { unreachable; }

  /// The `std.Build.Step.TopLevel` struct in `std.Build.Step`.
  pub const TopLevel = struct {

    /// Use `std.Build.Step.TopLevel.base_tag` from `std.Build.Step.TopLevel`. Defined as `.top_level`.
    pub const base_tag: Step.Tag = .top_level;

    /// Field of `std.Build.Step.TopLevel` with type `Step`.
    step: Step,

    /// Field of `std.Build.Step.TopLevel` with type `[]const u8`.
    description: []const u8,
  };

  /// The `std.Build.Step.StepOptions` struct in `std.Build.Step`.
  pub const StepOptions = struct {

    /// Field of `std.Build.Step.StepOptions` with type `Tag`.
    tag: Tag,

    /// Field of `std.Build.Step.StepOptions` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.Step.StepOptions` with type `*Build`.
    owner: *Build,

    /// Field of `std.Build.Step.StepOptions` with type `?usize`. Defaults to `null`.
    first_ret_addr: ?usize,

    /// Field of `std.Build.Step.StepOptions` with type `u64`. Defaults to `0`.
    max_rss: u64,
  };

  /// Call `std.Build.Step.init(options: StepOptions)`. The result type is `Step`.
  pub fn init(options: StepOptions) Step { unreachable; }

  /// Call `std.Build.Step.dependOn(step: *Step, other: *Step)`. The result type is `void`.
  pub fn dependOn(step: *Step, other: *Step) void { unreachable; }

  /// Call `std.Build.Step.cast(step: *Step, comptime T: type)`. The result type is `?*T`.
  pub fn cast(step: *Step, comptime T: type) ?*T { unreachable; }

  /// For debugging purposes, prints identifying information about this Step.
  pub fn dump(step: *Step, t: std.Io.Terminal) void { unreachable; }
};
