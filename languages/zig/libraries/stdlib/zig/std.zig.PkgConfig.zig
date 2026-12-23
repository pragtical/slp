const std = @import("std");

/// The more reusable pieces of the build system's pkg-config integration logic.
pub const PkgConfig = struct {

  /// The `std.zig.PkgConfig.Pkg` struct in `std.zig.PkgConfig`.
  pub const Pkg = struct {

    /// Field of `std.zig.PkgConfig.Pkg` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.zig.PkgConfig.Pkg` with type `[]const u8`.
    desc: []const u8,
  };

  /// Use `std.zig.PkgConfig.InitError` from `std.zig.PkgConfig`. Defined as `Allocator.Error || error{InvalidPkgConfigOutput}`.
  pub const InitError = Allocator.Error || error{InvalidPkgConfigOutput};

  /// The `std.zig.PkgConfig.Diagnostic` struct in `std.zig.PkgConfig`.
  pub const Diagnostic = struct {

    /// Field of `std.zig.PkgConfig.Diagnostic` with type `usize`.
    invalid_line_index: usize,

    /// Field of `std.zig.PkgConfig.Diagnostic` with type `[]const u8`.
    invalid_line: []const u8,
  };

  /// Parses the output of `pkg-config --list-all`.
  pub fn init(arena: Allocator, stdout: []const u8, diagnostic: ?*Diagnostic) InitError!PkgConfig { unreachable; }

  /// Call `std.zig.PkgConfig.find(pc: *const PkgConfig, lib_name: []const u8)`. The result type is `?usize`.
  pub fn find(pc: *const PkgConfig, lib_name: []const u8) ?usize { unreachable; }

  /// Call `std.zig.PkgConfig.exe(environ_map: *const std.process.Environ.Map)`. The result type is `[]const u8`.
  pub fn exe(environ_map: *const std.process.Environ.Map) []const u8 { unreachable; }

  /// The `std.zig.PkgConfig.Parsed` struct in `std.zig.PkgConfig`.
  pub const Parsed = struct {

    /// Field of `std.zig.PkgConfig.Parsed` with type `[]const []const u8`.
    cflags: []const []const u8,

    /// Field of `std.zig.PkgConfig.Parsed` with type `[]const []const u8`.
    libs: []const []const u8,

    /// Field of `std.zig.PkgConfig.Parsed` with type `[]const []const u8`.
    unknown_flags: []const []const u8,

    /// Field of `std.zig.PkgConfig.Parsed` with type `bool`.
    pthread: bool,
  };

  /// Use `std.zig.PkgConfig.ParseError` from `std.zig.PkgConfig`. Defined as `Allocator.Error || error{InvalidPkgConfigOutput}`.
  pub const ParseError = Allocator.Error || error{InvalidPkgConfigOutput};

  /// Parses the output of `pkg-config [name] --cflags --libs`.
  pub fn parse(arena: Allocator, stdout: []const u8) ParseError!Parsed { unreachable; }
};
