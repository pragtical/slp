const std = @import("std");

/// Access `std.Build.Step.TranslateC` after `const std = @import("std");`.
pub const TranslateC = struct {

  /// Use `std.Build.Step.TranslateC.base_tag` from `std.Build.Step.TranslateC`. Defined as `.translate_c`.
  pub const base_tag: Step.Tag = .translate_c;

  /// The `std.Build.Step.TranslateC.Options` struct in `std.Build.Step.TranslateC`.
  pub const Options = struct {

    /// Field of `std.Build.Step.TranslateC.Options` with type `std.Build.LazyPath`.
    root_source_file: std.Build.LazyPath,

    /// Field of `std.Build.Step.TranslateC.Options` with type `std.Build.ResolvedTarget`.
    target: std.Build.ResolvedTarget,

    /// Field of `std.Build.Step.TranslateC.Options` with type `std.builtin.Optimize`.
    optimize: std.builtin.Optimize,

    /// Field of `std.Build.Step.TranslateC.Options` with type `bool`. Defaults to `true`.
    link_libc: bool,
  };

  /// Call `std.Build.Step.TranslateC.create(owner: *std.Build, options: Options)`. The result type is `*TranslateC`.
  pub fn create(owner: *std.Build, options: Options) *TranslateC { unreachable; }

  /// The `std.Build.Step.TranslateC.AddExecutableOptions` struct in `std.Build.Step.TranslateC`.
  pub const AddExecutableOptions = struct {

    /// Field of `std.Build.Step.TranslateC.AddExecutableOptions` with type `?[]const u8`. Defaults to `null`.
    name: ?[]const u8,

    /// Field of `std.Build.Step.TranslateC.AddExecutableOptions` with type `?std.SemanticVersion`. Defaults to `null`.
    version: ?std.SemanticVersion,

    /// Field of `std.Build.Step.TranslateC.AddExecutableOptions` with type `?std.Build.ResolvedTarget`. Defaults to `null`.
    target: ?std.Build.ResolvedTarget,

    /// Field of `std.Build.Step.TranslateC.AddExecutableOptions` with type `?std.builtin.Optimize`. Defaults to `null`.
    optimize: ?std.builtin.Optimize,

    /// Field of `std.Build.Step.TranslateC.AddExecutableOptions` with type `?std.builtin.LinkMode`. Defaults to `null`.
    linkage: ?std.builtin.LinkMode,
  };

  /// Call `std.Build.Step.TranslateC.getOutput(translate_c: *TranslateC)`. The result type is `std.Build.LazyPath`.
  pub fn getOutput(translate_c: *TranslateC) std.Build.LazyPath { unreachable; }

  /// Creates a module from the translated source and adds it to the package's
  /// module set making it available to other packages which depend on this one.
  /// `createModule` can be used instead to create a private module.
  pub fn addModule(translate_c: *TranslateC, name: []const u8) *std.Build.Module { unreachable; }

  /// Creates a private module from the translated source to be used by the
  /// current package, but not exposed to other packages depending on this one.
  /// `addModule` can be used instead to create a public module.
  pub fn createModule(translate_c: *TranslateC) *std.Build.Module { unreachable; }

  /// Call `std.Build.Step.TranslateC.addAfterIncludePath(translate_c: *TranslateC, lazy_path: LazyPath)`. The result type is `void`.
  pub fn addAfterIncludePath(translate_c: *TranslateC, lazy_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.TranslateC.addSystemIncludePath(translate_c: *TranslateC, lazy_path: LazyPath)`. The result type is `void`.
  pub fn addSystemIncludePath(translate_c: *TranslateC, lazy_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.TranslateC.addIncludePath(translate_c: *TranslateC, lazy_path: LazyPath)`. The result type is `void`.
  pub fn addIncludePath(translate_c: *TranslateC, lazy_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.TranslateC.addConfigHeader(translate_c: *TranslateC, config_header: *Step.ConfigHeader)`. The result type is `void`.
  pub fn addConfigHeader(translate_c: *TranslateC, config_header: *Step.ConfigHeader) void { unreachable; }

  /// Call `std.Build.Step.TranslateC.addSystemFrameworkPath(translate_c: *TranslateC, directory_path: LazyPath)`. The result type is `void`.
  pub fn addSystemFrameworkPath(translate_c: *TranslateC, directory_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.TranslateC.addFrameworkPath(translate_c: *TranslateC, directory_path: LazyPath)`. The result type is `void`.
  pub fn addFrameworkPath(translate_c: *TranslateC, directory_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.TranslateC.addCheckFile(translate_c: *TranslateC, expected_matches: []const []const u8)`. The result type is `*Step.CheckFile`.
  pub fn addCheckFile(translate_c: *TranslateC, expected_matches: []const []const u8) *Step.CheckFile { unreachable; }

  /// If the value is omitted, it is set to 1.
  /// `name` and `value` need not live longer than the function call.
  pub fn defineCMacro(translate_c: *TranslateC, name: []const u8, value: ?[]const u8) void { unreachable; }

  /// name_and_value looks like [name]=[value].
  pub fn defineCMacroRaw(translate_c: *TranslateC, name_and_value: []const u8) void { unreachable; }

  /// Append arbitrary C compiler CLI arguments to the translation unit.
  pub fn addCFlags(translate_c: *TranslateC, args: []const []const u8) void { unreachable; }

  /// Call `std.Build.Step.TranslateC.linkSystemLibrary(translate_c: *TranslateC, name: []const u8, options: std.Build.Module.LinkSystemLibraryOptions)`. The result type is `void`.
  pub fn linkSystemLibrary(translate_c: *TranslateC, name: []const u8, options: std.Build.Module.LinkSystemLibraryOptions) void { unreachable; }
};
