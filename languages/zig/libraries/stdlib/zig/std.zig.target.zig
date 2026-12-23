const std = @import("std");

/// Access `std.zig.target` after `const std = @import("std");`.
pub const target = struct {

  /// The `std.zig.target.ArchOsAbi` struct in `std.zig.target`.
  pub const ArchOsAbi = struct {

    /// Field of `std.zig.target.ArchOsAbi` with type `std.Target.Cpu.Arch`.
    arch: std.Target.Cpu.Arch,

    /// Field of `std.zig.target.ArchOsAbi` with type `std.Target.Os.Tag`.
    os: std.Target.Os.Tag,

    /// Field of `std.zig.target.ArchOsAbi` with type `std.Target.Abi`.
    abi: std.Target.Abi,

    /// Field of `std.zig.target.ArchOsAbi` with type `?std.SemanticVersion`. Defaults to `null`.
    os_ver: ?std.SemanticVersion,

    /// Minimum glibc version that provides support for the arch/OS when ABI is GNU. Note that Zig
    /// can only target glibc 2.2.5+, so `null` means the minimum is older than that.
    glibc_min: ?std.SemanticVersion,

    /// Override for `glibcRuntimeTriple` when glibc has an unusual directory name for the target.
    glibc_triple: ?[]const u8,
  };

  /// Use `std.zig.target.available_libcs` from `std.zig.target`. See `target.zig` for the target-specific definition.
  pub const available_libcs = undefined;

  /// Call `std.zig.target.canBuildLibC(target: *const std.Target)`. The result type is `bool`.
  pub fn canBuildLibC(target: *const std.Target) bool { unreachable; }

  /// Call `std.zig.target.hurdTupleSimple(allocator: Allocator, arch: std.Target.Cpu.Arch, abi: std.Target.Abi)`. The result type is `![]u8`.
  pub fn hurdTupleSimple(allocator: Allocator, arch: std.Target.Cpu.Arch, abi: std.Target.Abi) ![]u8 { unreachable; }

  /// Call `std.zig.target.hurdTuple(allocator: Allocator, target: *const std.Target)`. The result type is `![]u8`.
  pub fn hurdTuple(allocator: Allocator, target: *const std.Target) ![]u8 { unreachable; }

  /// Call `std.zig.target.linuxTripleSimple(allocator: Allocator, arch: std.Target.Cpu.Arch, os_tag: std.Target.Os.Tag, abi: std.Target.Abi)`. The result type is `![]u8`.
  pub fn linuxTripleSimple(allocator: Allocator, arch: std.Target.Cpu.Arch, os_tag: std.Target.Os.Tag, abi: std.Target.Abi) ![]u8 { unreachable; }

  /// Call `std.zig.target.linuxTriple(allocator: Allocator, target: *const std.Target)`. The result type is `![]u8`.
  pub fn linuxTriple(allocator: Allocator, target: *const std.Target) ![]u8 { unreachable; }

  /// Returns the subdirectory triple to be used to find the correct glibc for the given `arch`, `os`,
  /// and `abi` in an installation directory created by glibc's `build-many-glibcs.py` script.
  ///
  /// `os` must be `.linux` or `.hurd`. `abi` must be a GNU ABI, i.e. `.isGnu()`.
  pub fn glibcRuntimeTriple(allocator: Allocator, arch: std.Target.Cpu.Arch, os: std.Target.Os.Tag, abi: std.Target.Abi) Allocator.Error![]const u8 { unreachable; }

  /// Returns the subdirectory triple to be used to find the correct musl for the given `arch` and
  /// `abi` in an installation directory.
  ///
  /// `abi` must be a musl ABI, i.e. `.isMusl()`.
  pub fn muslRuntimeTriple(allocator: Allocator, arch: std.Target.Cpu.Arch, abi: std.Target.Abi) Allocator.Error![]const u8 { unreachable; }

  /// Call `std.zig.target.osArchName(target: *const std.Target)`. The result type is `[:0]const u8`.
  pub fn osArchName(target: *const std.Target) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.muslArchName(arch: std.Target.Cpu.Arch, abi: std.Target.Abi)`. The result type is `[:0]const u8`.
  pub fn muslArchName(arch: std.Target.Cpu.Arch, abi: std.Target.Abi) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.muslArchNameHeaders(arch: std.Target.Cpu.Arch)`. The result type is `[:0]const u8`.
  pub fn muslArchNameHeaders(arch: std.Target.Cpu.Arch) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.muslAbiNameHeaders(abi: std.Target.Abi)`. The result type is `[:0]const u8`.
  pub fn muslAbiNameHeaders(abi: std.Target.Abi) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.glibcArchNameHeaders(arch: std.Target.Cpu.Arch)`. The result type is `[:0]const u8`.
  pub fn glibcArchNameHeaders(arch: std.Target.Cpu.Arch) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.glibcAbiNameHeaders(abi: std.Target.Abi)`. The result type is `[:0]const u8`.
  pub fn glibcAbiNameHeaders(abi: std.Target.Abi) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.freebsdArchNameHeaders(arch: std.Target.Cpu.Arch)`. The result type is `[:0]const u8`.
  pub fn freebsdArchNameHeaders(arch: std.Target.Cpu.Arch) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.netbsdArchNameHeaders(arch: std.Target.Cpu.Arch)`. The result type is `[:0]const u8`.
  pub fn netbsdArchNameHeaders(arch: std.Target.Cpu.Arch) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.netbsdAbiNameHeaders(abi: std.Target.Abi)`. The result type is `[:0]const u8`.
  pub fn netbsdAbiNameHeaders(abi: std.Target.Abi) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.openbsdArchNameHeaders(arch: std.Target.Cpu.Arch)`. The result type is `[:0]const u8`.
  pub fn openbsdArchNameHeaders(arch: std.Target.Cpu.Arch) [:0]const u8 { unreachable; }

  /// Call `std.zig.target.isLibCLibName(target: *const std.Target, name: []const u8)`. The result type is `bool`.
  pub fn isLibCLibName(target: *const std.Target, name: []const u8) bool { unreachable; }

  /// Call `std.zig.target.isLibCxxLibName(target: *const std.Target, name: []const u8)`. The result type is `bool`.
  pub fn isLibCxxLibName(target: *const std.Target, name: []const u8) bool { unreachable; }

  /// Call `std.zig.target.intByteSize(target: *const std.Target, bits: u16)`. The result type is `u16`.
  pub fn intByteSize(target: *const std.Target, bits: u16) u16 { unreachable; }

  /// Call `std.zig.target.intAlignment(target: *const std.Target, bits: u16)`. The result type is `u16`.
  pub fn intAlignment(target: *const std.Target, bits: u16) u16 { unreachable; }

  /// Call `std.zig.target.compilerRtFloatAbi(target: *const std.Target, bits: u16)`. The result type is `std.Target.Abi.Float`.
  pub fn compilerRtFloatAbi(target: *const std.Target, bits: u16) std.Target.Abi.Float { unreachable; }
};
