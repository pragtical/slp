const std = @import("std");

/// Access `std.Build.Step.InstallDir` after `const std = @import("std");`.
pub const InstallDir = struct {

  /// Use `std.Build.Step.InstallDir.base_tag` from `std.Build.Step.InstallDir`. Defined as `.install_dir`.
  pub const base_tag: Step.Tag = .install_dir;

  /// The `std.Build.Step.InstallDir.Options` struct in `std.Build.Step.InstallDir`.
  pub const Options = struct {

    /// Field of `std.Build.Step.InstallDir.Options` with type `LazyPath`.
    source_dir: LazyPath,

    /// Field of `std.Build.Step.InstallDir.Options` with type `std.Build.InstallDir`.
    install_dir: std.Build.InstallDir,

    /// Field of `std.Build.Step.InstallDir.Options` with type `[]const u8`.
    install_subdir: []const u8,

    /// File paths which end in any of these suffixes will be excluded
    /// from being installed.
    exclude_extensions: []const []const u8,

    /// Only file paths which end in any of these suffixes will be included
    /// in installation. `null` means all suffixes are valid for this option.
    /// `exclude_extensions` take precedence over `include_extensions`
    include_extensions: ?[]const []const u8,

    /// File paths which end in any of these suffixes will result in
    /// empty files being installed. This is mainly intended for large
    /// test.zig files in order to prevent needless installation bloat.
    /// However if the files were not present at all, then
    /// `@import("test.zig")` would be a compile error.
    blank_extensions: []const []const u8,
  };

  /// Call `std.Build.Step.InstallDir.create(owner: *std.Build, options: Options)`. The result type is `*InstallDir`.
  pub fn create(owner: *std.Build, options: Options) *InstallDir { unreachable; }
};
