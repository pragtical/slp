const std = @import("std");

/// See the render function implementation for documentation of the fields.
pub const LibCInstallation = struct {

  /// Use `std.zig.LibCInstallation.FindError` from `std.zig.LibCInstallation`. See `LibCInstallation.zig` for the target-specific definition.
  pub const FindError = undefined;

  /// Call `std.zig.LibCInstallation.parse(allocator: Allocator, io: Io, libc_file: []const u8, target: *const std.Target)`. The result type is `!LibCInstallation`.
  pub fn parse(allocator: Allocator, io: Io, libc_file: []const u8, target: *const std.Target) !LibCInstallation { unreachable; }

  /// Call `std.zig.LibCInstallation.render(self: LibCInstallation, out: *std.Io.Writer)`. The result type is `!void`.
  pub fn render(self: LibCInstallation, out: *std.Io.Writer) !void { unreachable; }

  /// The `std.zig.LibCInstallation.FindNativeOptions` struct in `std.zig.LibCInstallation`.
  pub const FindNativeOptions = struct {

    /// Field of `std.zig.LibCInstallation.FindNativeOptions` with type `*const std.Target`.
    target: *const std.Target,

    /// Field of `std.zig.LibCInstallation.FindNativeOptions` with type `*const Environ.Map`.
    environ_map: *const Environ.Map,

    /// If enabled, will print human-friendly errors to stderr.
    verbose: bool,
  };

  /// Finds the default, native libc.
  pub fn findNative(gpa: Allocator, io: Io, args: FindNativeOptions) FindError!LibCInstallation { unreachable; }

  /// Must be the same allocator passed to `parse` or `findNative`.
  pub fn deinit(self: *LibCInstallation, allocator: Allocator) void { unreachable; }

  /// The `std.zig.LibCInstallation.CCPrintFileNameOptions` struct in `std.zig.LibCInstallation`.
  pub const CCPrintFileNameOptions = struct {

    /// Field of `std.zig.LibCInstallation.CCPrintFileNameOptions` with type `*const Environ.Map`.
    environ_map: *const Environ.Map,

    /// Field of `std.zig.LibCInstallation.CCPrintFileNameOptions` with type `[]const u8`.
    search_basename: []const u8,

    /// Field of `std.zig.LibCInstallation.CCPrintFileNameOptions` with type `enum { full_path, only_dir }`.
    want_dirname: enum { full_path, only_dir },

    /// Field of `std.zig.LibCInstallation.CCPrintFileNameOptions` with type `bool`. Defaults to `false`.
    verbose: bool,
  };

  /// These are basenames. This data is produced with a pure function. See also
  /// `CsuPaths`.
  pub const CrtBasenames = struct {

    /// Field of `std.zig.LibCInstallation.CrtBasenames` with type `?[]const u8`. Defaults to `null`.
    crt0: ?[]const u8,

    /// Field of `std.zig.LibCInstallation.CrtBasenames` with type `?[]const u8`. Defaults to `null`.
    crti: ?[]const u8,

    /// Field of `std.zig.LibCInstallation.CrtBasenames` with type `?[]const u8`. Defaults to `null`.
    crtbegin: ?[]const u8,

    /// Field of `std.zig.LibCInstallation.CrtBasenames` with type `?[]const u8`. Defaults to `null`.
    crtend: ?[]const u8,

    /// Field of `std.zig.LibCInstallation.CrtBasenames` with type `?[]const u8`. Defaults to `null`.
    crtn: ?[]const u8,

    /// The `std.zig.LibCInstallation.CrtBasenames.GetArgs` struct in `std.zig.LibCInstallation.CrtBasenames`.
    pub const GetArgs = struct {

      /// Field of `std.zig.LibCInstallation.CrtBasenames.GetArgs` with type `*const std.Target`.
      target: *const std.Target,

      /// Field of `std.zig.LibCInstallation.CrtBasenames.GetArgs` with type `bool`.
      link_libc: bool,

      /// Field of `std.zig.LibCInstallation.CrtBasenames.GetArgs` with type `std.lang.OutputMode`.
      output_mode: std.lang.OutputMode,

      /// Field of `std.zig.LibCInstallation.CrtBasenames.GetArgs` with type `std.lang.LinkMode`.
      link_mode: std.lang.LinkMode,

      /// Field of `std.zig.LibCInstallation.CrtBasenames.GetArgs` with type `bool`.
      pie: bool,
    };

    /// Determine file system path names of C runtime startup objects for supported
    /// link modes.
    pub fn get(args: GetArgs) CrtBasenames { unreachable; }
  };

  /// The `std.zig.LibCInstallation.CrtPaths` struct in `std.zig.LibCInstallation`.
  pub const CrtPaths = struct {

    /// Field of `std.zig.LibCInstallation.CrtPaths` with type `?Path`. Defaults to `null`.
    crt0: ?Path,

    /// Field of `std.zig.LibCInstallation.CrtPaths` with type `?Path`. Defaults to `null`.
    crti: ?Path,

    /// Field of `std.zig.LibCInstallation.CrtPaths` with type `?Path`. Defaults to `null`.
    crtbegin: ?Path,

    /// Field of `std.zig.LibCInstallation.CrtPaths` with type `?Path`. Defaults to `null`.
    crtend: ?Path,

    /// Field of `std.zig.LibCInstallation.CrtPaths` with type `?Path`. Defaults to `null`.
    crtn: ?Path,
  };

  /// Call `std.zig.LibCInstallation.resolveCrtPaths(lci: LibCInstallation, arena: Allocator, crt_basenames: CrtBasenames, target: *const std.Target)`. The result type is `error{ OutOfMemory, LibCInstallationMissingCcDir, LibCInstallationMissingCrtDir }!CrtPaths`.
  pub fn resolveCrtPaths(lci: LibCInstallation, arena: Allocator, crt_basenames: CrtBasenames, target: *const std.Target) error{ OutOfMemory, LibCInstallationMissingCcDir, LibCInstallationMissingCrtDir }!CrtPaths { unreachable; }

  /// Call `std.zig.LibCInstallation.addToHash(opt_lci: ?*const LibCInstallation, hh: *Cache.HashHelper, abi: std.Target.Abi)`. The result type is `void`.
  pub fn addToHash(opt_lci: ?*const LibCInstallation, hh: *Cache.HashHelper, abi: std.Target.Abi) void { unreachable; }
};
