const std = @import("std");

/// A helper type for loading an ELF file and collecting its DWARF debug information, unwind
/// information, and symbol table.
pub const ElfFile = struct {

  /// The `std.debug.ElfFile.UnwindSection` struct in `std.debug.ElfFile`.
  pub const UnwindSection = struct {

    /// Field of `std.debug.ElfFile.UnwindSection` with type `u64`.
    vaddr: u64,

    /// Field of `std.debug.ElfFile.UnwindSection` with type `[]const u8`.
    bytes: []const u8,
  };

  /// The `std.debug.ElfFile.SymtabSection` struct in `std.debug.ElfFile`.
  pub const SymtabSection = struct {

    /// Field of `std.debug.ElfFile.SymtabSection` with type `u64`.
    entry_size: u64,

    /// Field of `std.debug.ElfFile.SymtabSection` with type `[]const u8`.
    bytes: []const u8,
  };

  /// The `std.debug.ElfFile.DebugInfoSearchPaths` struct in `std.debug.ElfFile`.
  pub const DebugInfoSearchPaths = struct {

    /// The location of a debuginfod client directory, which acts as a search path for build IDs. If
    /// given, we can load from this directory opportunistically, but make no effort to populate it.
    /// To avoid allocation when building the search paths, this is given as two components which
    /// will be concatenated.
    debuginfod_client: ?[2][]const u8,

    /// All "global debug directories" on the system. These are used as search paths for both debug
    /// links and build IDs. On typical systems this is just "/usr/lib/debug".
    global_debug: []const []const u8,

    /// The path to the dirname of the ELF file, which acts as a search path for debug links.
    exe_dir: ?[]const u8,

    /// Use `std.debug.ElfFile.DebugInfoSearchPaths.none` from `std.debug.ElfFile.DebugInfoSearchPaths`. See `ElfFile.zig` for the target-specific definition.
    pub const none: DebugInfoSearchPaths = undefined;

    /// Call `std.debug.ElfFile.DebugInfoSearchPaths.native(exe_path: []const u8)`. The result type is `DebugInfoSearchPaths`.
    pub fn native(exe_path: []const u8) DebugInfoSearchPaths { unreachable; }
  };

  /// Call `std.debug.ElfFile.deinit(ef: *ElfFile, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(ef: *ElfFile, gpa: Allocator) void { unreachable; }

  /// Use `std.debug.ElfFile.LoadError` from `std.debug.ElfFile`. See `ElfFile.zig` for the target-specific definition.
  pub const LoadError = undefined;

  /// Call `std.debug.ElfFile.load(gpa: Allocator, io: Io, elf_file: Io.File, opt_build_id: ?[]const u8, di_search_paths: *const DebugInfoSearchPaths)`. The result type is `LoadError!ElfFile`.
  pub fn load(gpa: Allocator, io: Io, elf_file: Io.File, opt_build_id: ?[]const u8, di_search_paths: *const DebugInfoSearchPaths) LoadError!ElfFile { unreachable; }

  /// Call `std.debug.ElfFile.searchSymtab(ef: *ElfFile, gpa: Allocator, vaddr: u64)`. The result type is `error`.
  pub fn searchSymtab(ef: *ElfFile, gpa: Allocator, vaddr: u64) error { unreachable; }
};
