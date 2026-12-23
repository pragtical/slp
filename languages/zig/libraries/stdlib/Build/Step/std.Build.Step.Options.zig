const std = @import("std");

/// Access `std.Build.Step.Options` after `const std = @import("std");`.
pub const Options = struct {

  /// Use `std.Build.Step.Options.base_tag` from `std.Build.Step.Options`. Defined as `.options`.
  pub const base_tag: Step.Tag = .options;

  /// The `std.Build.Step.Options.NamedPath` struct in `std.Build.Step.Options`.
  pub const NamedPath = struct {

    /// Field of `std.Build.Step.Options.NamedPath` with type `Configuration.String`.
    name: Configuration.String,

    /// Field of `std.Build.Step.Options.NamedPath` with type `LazyPath`.
    path: LazyPath,
  };

  /// Call `std.Build.Step.Options.create(owner: *std.Build)`. The result type is `*Options`.
  pub fn create(owner: *std.Build) *Options { unreachable; }

  /// Call `std.Build.Step.Options.addOption(options: *Options, comptime T: type, name: []const u8, value: T)`. The result type is `void`.
  pub fn addOption(options: *Options, comptime T: type, name: []const u8, value: T) void { unreachable; }

  /// The added option has type `[]const u8` and value of the provided file path. If the provided path is a
  /// generated file, causes a transitive dependency on the file's contents.
  ///
  /// See also:
  /// * `addOptionPathDirectory`
  /// * `addOptionPathUntracked`
  pub fn addOptionPath(options: *Options, name: []const u8, path: LazyPath) void { unreachable; }

  /// The added option has type `[]const u8` and value of the provided directory path. Causes a transitive
  /// dependency through Options on the directory's contents.
  ///
  /// See also:
  /// * `addOptionPath`
  /// * `addOptionPathUntracked`
  pub fn addOptionPathDirectory(options: *Options, name: []const u8, path: LazyPath) void { unreachable; }

  /// The added option has type `[]const u8` and value of the provided path. The resolved path is interpreted as
  /// a string without tracking anything about the meaning or contents, and therefore may be a file, directory,
  /// not exist, or even be an invalid path, and likewise does not create any file system or `Step` dependencies.
  ///
  /// See also:
  /// * `addOptionPath`
  pub fn addOptionPathUntracked(options: *Options, name: []const u8, path: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.Options.createModule(options: *Options)`. The result type is `*std.Build.Module`.
  pub fn createModule(options: *Options) *std.Build.Module { unreachable; }

  /// Returns the main artifact of this Build Step which is a Zig source file
  /// generated from the key-value pairs of the Options.
  pub fn getOutput(options: *Options) LazyPath { unreachable; }
};
