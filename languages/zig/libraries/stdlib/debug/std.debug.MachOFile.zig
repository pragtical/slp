const std = @import("std");

/// Access `std.debug.MachOFile` after `const std = @import("std");`.
pub const MachOFile = struct {

  /// Use `std.debug.MachOFile.Error` from `std.debug.MachOFile`. See `MachOFile.zig` for the target-specific definition.
  pub const Error = undefined;

  /// Call `std.debug.MachOFile.deinit(mf: *MachOFile, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(mf: *MachOFile, gpa: Allocator) void { unreachable; }

  /// Call `std.debug.MachOFile.load(gpa: Allocator, io: Io, path: []const u8, arch: std.Target.Cpu.Arch)`. The result type is `Error!MachOFile`.
  pub fn load(gpa: Allocator, io: Io, path: []const u8, arch: std.Target.Cpu.Arch) Error!MachOFile { unreachable; }

  /// Call `std.debug.MachOFile.getDwarfForAddress(mf: *MachOFile, gpa: Allocator, io: Io, vaddr: u64)`. The result type is `!struct { *Dwarf, u64 }`.
  pub fn getDwarfForAddress(mf: *MachOFile, gpa: Allocator, io: Io, vaddr: u64) !struct { *Dwarf, u64 } { unreachable; }

  /// Call `std.debug.MachOFile.lookupSymbolName(mf: *MachOFile, vaddr: u64)`. The result type is `error{MissingDebugInfo}![]const u8`.
  pub fn lookupSymbolName(mf: *MachOFile, vaddr: u64) error{MissingDebugInfo}![]const u8 { unreachable; }
};
