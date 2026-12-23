const std = @import("std");

/// Access `std.Build.Cache.Path` after `const std = @import("std");`.
pub const Path = struct {

  /// Call `std.Build.Cache.Path.clone(p: Path, arena: Allocator)`. The result type is `Allocator.Error!Path`.
  pub fn clone(p: Path, arena: Allocator) Allocator.Error!Path { unreachable; }

  /// Call `std.Build.Cache.Path.cwd()`. The result type is `Path`.
  pub fn cwd() Path { unreachable; }

  /// Call `std.Build.Cache.Path.initCwd(sub_path: []const u8)`. The result type is `Path`.
  pub fn initCwd(sub_path: []const u8) Path { unreachable; }

  /// Call `std.Build.Cache.Path.join(p: Path, arena: Allocator, sub_path: []const u8)`. The result type is `Allocator.Error!Path`.
  pub fn join(p: Path, arena: Allocator, sub_path: []const u8) Allocator.Error!Path { unreachable; }

  /// Call `std.Build.Cache.Path.resolvePosix(p: Path, arena: Allocator, sub_path: []const u8)`. The result type is `Allocator.Error!Path`.
  pub fn resolvePosix(p: Path, arena: Allocator, sub_path: []const u8) Allocator.Error!Path { unreachable; }

  /// Call `std.Build.Cache.Path.joinString(p: Path, gpa: Allocator, sub_path: []const u8)`. The result type is `Allocator.Error![]u8`.
  pub fn joinString(p: Path, gpa: Allocator, sub_path: []const u8) Allocator.Error![]u8 { unreachable; }

  /// Call `std.Build.Cache.Path.joinStringZ(p: Path, gpa: Allocator, sub_path: []const u8)`. The result type is `Allocator.Error![:0]u8`.
  pub fn joinStringZ(p: Path, gpa: Allocator, sub_path: []const u8) Allocator.Error![:0]u8 { unreachable; }

  /// Call `std.Build.Cache.Path.openFile(p: Path, io: Io, sub_path: []const u8, flags: Io.Dir.OpenFileOptions)`. The result type is `!Io.File`.
  pub fn openFile(p: Path, io: Io, sub_path: []const u8, flags: Io.Dir.OpenFileOptions) !Io.File { unreachable; }

  /// Call `std.Build.Cache.Path.openDir(p: Path, io: Io, sub_path: []const u8, args: Io.Dir.OpenOptions)`. The result type is `Io.Dir.OpenError!Io.Dir`.
  pub fn openDir(p: Path, io: Io, sub_path: []const u8, args: Io.Dir.OpenOptions) Io.Dir.OpenError!Io.Dir { unreachable; }

  /// Call `std.Build.Cache.Path.createDirPathOpen(p: Path, io: Io, sub_path: []const u8, opts: Io.Dir.CreateDirPathOpenOptions)`. The result type is `!Io.Dir`.
  pub fn createDirPathOpen(p: Path, io: Io, sub_path: []const u8, opts: Io.Dir.CreateDirPathOpenOptions) !Io.Dir { unreachable; }

  /// Call `std.Build.Cache.Path.statFile(p: Path, io: Io, sub_path: []const u8)`. The result type is `!Io.Dir.Stat`.
  pub fn statFile(p: Path, io: Io, sub_path: []const u8) !Io.Dir.Stat { unreachable; }

  /// Call `std.Build.Cache.Path.atomicFile(p: Path, io: Io, sub_path: []const u8, options: Io.Dir.CreateFileAtomicOptions, buf: *[Io.Dir.max_path_bytes]u8)`. The result type is `!Io.File.Atomic`.
  pub fn atomicFile(p: Path, io: Io, sub_path: []const u8, options: Io.Dir.CreateFileAtomicOptions, buf: *[Io.Dir.max_path_bytes]u8) !Io.File.Atomic { unreachable; }

  /// Call `std.Build.Cache.Path.access(p: Path, io: Io, sub_path: []const u8, flags: Io.Dir.AccessOptions)`. The result type is `!void`.
  pub fn access(p: Path, io: Io, sub_path: []const u8, flags: Io.Dir.AccessOptions) !void { unreachable; }

  /// Call `std.Build.Cache.Path.createDirPath(p: Path, io: Io, sub_path: []const u8)`. The result type is `!void`.
  pub fn createDirPath(p: Path, io: Io, sub_path: []const u8) !void { unreachable; }

  /// Call `std.Build.Cache.Path.toString(p: Path, allocator: Allocator)`. The result type is `Allocator.Error![]u8`.
  pub fn toString(p: Path, allocator: Allocator) Allocator.Error![]u8 { unreachable; }

  /// Call `std.Build.Cache.Path.toStringZ(p: Path, allocator: Allocator)`. The result type is `Allocator.Error![:0]u8`.
  pub fn toStringZ(p: Path, allocator: Allocator) Allocator.Error![:0]u8 { unreachable; }

  /// Call `std.Build.Cache.Path.fmtEscapeString(path: Path)`. The result type is `std.fmt.Alt(Path, formatEscapeString)`.
  pub fn fmtEscapeString(path: Path) std.fmt.Alt(Path, formatEscapeString) { unreachable; }

  /// Call `std.Build.Cache.Path.formatEscapeString(path: Path, writer: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
  pub fn formatEscapeString(path: Path, writer: *Io.Writer) Io.Writer.Error!void { unreachable; }

  /// Deprecated, use double quoted escape to print paths.
  pub fn fmtEscapeChar(path: Path) std.fmt.Alt(Path, formatEscapeChar) { unreachable; }

  /// Deprecated, use double quoted escape to print paths.
  pub fn formatEscapeChar(path: Path, writer: *Io.Writer) Io.Writer.Error!void { unreachable; }

  /// Call `std.Build.Cache.Path.format(self: Path, writer: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
  pub fn format(self: Path, writer: *Io.Writer) Io.Writer.Error!void { unreachable; }

  /// Call `std.Build.Cache.Path.eql(self: Path, other: Path)`. The result type is `bool`.
  pub fn eql(self: Path, other: Path) bool { unreachable; }

  /// Call `std.Build.Cache.Path.subPathOpt(self: Path)`. The result type is `?[]const u8`.
  pub fn subPathOpt(self: Path) ?[]const u8 { unreachable; }

  /// Call `std.Build.Cache.Path.subPathOrDot(self: Path)`. The result type is `[]const u8`.
  pub fn subPathOrDot(self: Path) []const u8 { unreachable; }

  /// Call `std.Build.Cache.Path.stem(p: Path)`. The result type is `[]const u8`.
  pub fn stem(p: Path) []const u8 { unreachable; }

  /// Call `std.Build.Cache.Path.dirname(p: Path)`. The result type is `?Path`.
  pub fn dirname(p: Path) ?Path { unreachable; }

  /// Call `std.Build.Cache.Path.basename(p: Path)`. The result type is `[]const u8`.
  pub fn basename(p: Path) []const u8 { unreachable; }

  /// Useful to make `Path` a key in `std.ArrayHashMap`.
  pub const TableAdapter = struct {

    /// Use `std.Build.Cache.Path.TableAdapter.Hash` from `std.Build.Cache.Path.TableAdapter`. Defined as `std.hash.Wyhash`.
    pub const Hash = std.hash.Wyhash;

    /// Call `std.Build.Cache.Path.TableAdapter.hash(self: TableAdapter, a: Cache.Path)`. The result type is `u32`.
    pub fn hash(self: TableAdapter, a: Cache.Path) u32 { unreachable; }

    /// Call `std.Build.Cache.Path.TableAdapter.eql(self: TableAdapter, a: Cache.Path, b: Cache.Path, b_index: usize)`. The result type is `bool`.
    pub fn eql(self: TableAdapter, a: Cache.Path, b: Cache.Path, b_index: usize) bool { unreachable; }
  };
};
