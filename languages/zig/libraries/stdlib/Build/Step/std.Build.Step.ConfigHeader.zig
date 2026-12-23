const std = @import("std");

/// Access `std.Build.Step.ConfigHeader` after `const std = @import("std");`.
pub const ConfigHeader = struct {

  /// Use `std.Build.Step.ConfigHeader.base_tag` from `std.Build.Step.ConfigHeader`. Defined as `.config_header`.
  pub const base_tag: Step.Tag = .config_header;

  /// The `std.Build.Step.ConfigHeader.Style` union in `std.Build.Step.ConfigHeader`.
  pub const Style = union {

    /// A configure format supported by autotools that uses `#undef foo` to
    /// mark lines that can be substituted with different values.
    autoconf_undef,

    /// A configure format supported by autotools that uses `@FOO@` output variables.
    autoconf_at,

    /// The configure format supported by CMake. It uses `@FOO@`, `${}` and
    /// `#cmakedefine` for template substitution.
    cmake,

    /// The configure format supported by Meson. It uses `@FOO@`, and
    /// `#mesondefine` for template substitution.
    meson,

    /// Instead of starting with an input file, start with nothing.
    blank,

    /// Start with nothing, like blank, and output a nasm .asm file.
    nasm,

    /// Call `std.Build.Step.ConfigHeader.Style.getPath(style: Style)`. The result type is `?std.Build.LazyPath`.
    pub fn getPath(style: Style) ?std.Build.LazyPath { unreachable; }
  };

  /// The `std.Build.Step.ConfigHeader.Value` union in `std.Build.Step.ConfigHeader`.
  pub const Value = union {

    /// Use `.undef` when a `std.Build.Step.ConfigHeader.Value` value is expected.
    undef,

    /// Use `.defined` when a `std.Build.Step.ConfigHeader.Value` value is expected.
    defined,

    /// Use `.boolean` when a `std.Build.Step.ConfigHeader.Value` value is expected.
    boolean,

    /// Use `.int` when a `std.Build.Step.ConfigHeader.Value` value is expected.
    int,

    /// Use `.ident` when a `std.Build.Step.ConfigHeader.Value` value is expected.
    ident,

    /// Use `.string` when a `std.Build.Step.ConfigHeader.Value` value is expected.
    string,
  };

  /// The `std.Build.Step.ConfigHeader.Options` struct in `std.Build.Step.ConfigHeader`.
  pub const Options = struct {

    /// Field of `std.Build.Step.ConfigHeader.Options` with type `Style`. Defaults to `.blank`.
    style: Style,

    /// Field of `std.Build.Step.ConfigHeader.Options` with type `?u64`. Defaults to `null`.
    max_bytes: ?u64,

    /// Field of `std.Build.Step.ConfigHeader.Options` with type `?[]const u8`. Defaults to `null`.
    include_path: ?[]const u8,

    /// Field of `std.Build.Step.ConfigHeader.Options` with type `?[]const u8`. Defaults to `null`.
    include_guard: ?[]const u8,

    /// Field of `std.Build.Step.ConfigHeader.Options` with type `?usize`. Defaults to `null`.
    first_ret_addr: ?usize,
  };

  /// Call `std.Build.Step.ConfigHeader.create(owner: *std.Build, options: Options)`. The result type is `*ConfigHeader`.
  pub fn create(owner: *std.Build, options: Options) *ConfigHeader { unreachable; }

  /// Call `std.Build.Step.ConfigHeader.addIdent(config_header: *ConfigHeader, name: []const u8, value: []const u8)`. The result type is `void`.
  pub fn addIdent(config_header: *ConfigHeader, name: []const u8, value: []const u8) void { unreachable; }

  /// Call `std.Build.Step.ConfigHeader.addValue(config_header: *ConfigHeader, name: []const u8, comptime T: type, value: T)`. The result type is `void`.
  pub fn addValue(config_header: *ConfigHeader, name: []const u8, comptime T: type, value: T) void { unreachable; }

  /// Call `std.Build.Step.ConfigHeader.addValues(config_header: *ConfigHeader, values: anytype)`. The result type is `void`.
  pub fn addValues(config_header: *ConfigHeader, values: anytype) void { unreachable; }

  /// Call `std.Build.Step.ConfigHeader.getOutputDir(ch: *ConfigHeader)`. The result type is `std.Build.LazyPath`.
  pub fn getOutputDir(ch: *ConfigHeader) std.Build.LazyPath { unreachable; }

  /// Call `std.Build.Step.ConfigHeader.getOutputFile(ch: *ConfigHeader)`. The result type is `std.Build.LazyPath`.
  pub fn getOutputFile(ch: *ConfigHeader) std.Build.LazyPath { unreachable; }
};
