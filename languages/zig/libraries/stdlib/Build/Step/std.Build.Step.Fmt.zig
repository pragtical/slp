const std = @import("std");

/// This step has two modes:
/// * Modify mode: directly modify source files, formatting them in place.
/// * Check mode: fail the step if a non-conforming file is found.
pub const Fmt = struct {

  /// Use `std.Build.Step.Fmt.base_tag` from `std.Build.Step.Fmt`. Defined as `.fmt`.
  pub const base_tag: Step.Tag = .fmt;

  /// The `std.Build.Step.Fmt.Options` struct in `std.Build.Step.Fmt`.
  pub const Options = struct {

    /// Field of `std.Build.Step.Fmt.Options` with type `[]const LazyPath`. Defaults to `&.{}`.
    paths: []const LazyPath,

    /// Field of `std.Build.Step.Fmt.Options` with type `[]const LazyPath`. Defaults to `&.{}`.
    exclude_paths: []const LazyPath,

    /// If true, fails the build step when any non-conforming files are encountered.
    check: bool,
  };

  /// Call `std.Build.Step.Fmt.create(owner: *std.Build, options: Options)`. The result type is `*Fmt`.
  pub fn create(owner: *std.Build, options: Options) *Fmt { unreachable; }
};
