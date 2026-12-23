const std = @import("std");

/// Access `std.Build.Step.UpdateSourceFiles` after `const std = @import("std");`.
pub const UpdateSourceFiles = struct {

  /// Use `std.Build.Step.UpdateSourceFiles.base_tag` from `std.Build.Step.UpdateSourceFiles`. Defined as `.update_source_files`.
  pub const base_tag: Step.Tag = .update_source_files;

  /// Use `std.Build.Step.UpdateSourceFiles.Embed` from `std.Build.Step.UpdateSourceFiles`. Defined as `Step.WriteFile.Embed`.
  pub const Embed = Step.WriteFile.Embed;

  /// Use `std.Build.Step.UpdateSourceFiles.Copy` from `std.Build.Step.UpdateSourceFiles`. Defined as `Step.WriteFile.Copy`.
  pub const Copy = Step.WriteFile.Copy;

  /// Call `std.Build.Step.UpdateSourceFiles.create(owner: *std.Build)`. The result type is `*UpdateSourceFiles`.
  pub fn create(owner: *std.Build) *UpdateSourceFiles { unreachable; }

  /// Overwrites a path relative to the build root with the contents of another file.
  ///
  /// Because it updates source files, this should not be used as part of the
  /// normal build process, but as a utility occasionally run by a developer with
  /// intent to modify source files and then commit those changes to version
  /// control.
  pub fn addCopyFileToSource(usf: *UpdateSourceFiles, src_file: std.Build.LazyPath, sub_path: []const u8) void { unreachable; }

  /// Overwrites a path relative to the package root with the provided bytes.
  ///
  /// Because it updates source files, this should not be used as part of the
  /// normal build process, but as a utility occasionally run by a developer with
  /// intent to modify source files and then commit those changes to version
  /// control.
  pub fn addBytesToSource(usf: *UpdateSourceFiles, contents: []const u8, sub_path: []const u8) void { unreachable; }
};
