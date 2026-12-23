const std = @import("std");

/// Fail the build step if a file does not match certain checks.
pub const CheckFile = struct {

  /// Use `std.Build.Step.CheckFile.base_tag` from `std.Build.Step.CheckFile`. Defined as `.check_file`.
  pub const base_tag: Step.Tag = .check_file;

  /// The `std.Build.Step.CheckFile.Options` struct in `std.Build.Step.CheckFile`.
  pub const Options = struct {

    /// Field of `std.Build.Step.CheckFile.Options` with type `[]const []const u8`. Defaults to `&.{}`.
    expected_matches: []const []const u8,

    /// Field of `std.Build.Step.CheckFile.Options` with type `?[]const u8`. Defaults to `null`.
    expected_exact: ?[]const u8,

    /// Field of `std.Build.Step.CheckFile.Options` with type `?u32`. Defaults to `null`.
    max_bytes: ?u32,
  };

  /// Call `std.Build.Step.CheckFile.create(owner: *std.Build, file: std.Build.LazyPath, options: Options)`. The result type is `*CheckFile`.
  pub fn create(owner: *std.Build, file: std.Build.LazyPath, options: Options) *CheckFile { unreachable; }

  /// Call `std.Build.Step.CheckFile.setName(check_file: *CheckFile, name: []const u8)`. The result type is `void`.
  pub fn setName(check_file: *CheckFile, name: []const u8) void { unreachable; }
};
