const std = @import("std");

/// Access `std.debug.Coverage` after `const std = @import("std");`.
pub const Coverage = struct {

  /// Use `std.debug.Coverage.init` from `std.debug.Coverage`. See `Coverage.zig` for the target-specific definition.
  pub const init: Coverage = undefined;

  /// The `std.debug.Coverage.String` enum in `std.debug.Coverage`.
  pub const String = enum {

    /// The `std.debug.Coverage.String.MapContext` struct in `std.debug.Coverage.String`.
    pub const MapContext = struct {

      /// Field of `std.debug.Coverage.String.MapContext` with type `[]const u8`.
      string_bytes: []const u8,

      /// Call `std.debug.Coverage.String.MapContext.eql(self: @This(), a: String, b: String, b_index: usize)`. The result type is `bool`.
      pub fn eql(self: @This(), a: String, b: String, b_index: usize) bool { unreachable; }

      /// Call `std.debug.Coverage.String.MapContext.hash(self: @This(), a: String)`. The result type is `u32`.
      pub fn hash(self: @This(), a: String) u32 { unreachable; }
    };

    /// The `std.debug.Coverage.String.SliceAdapter` struct in `std.debug.Coverage.String`.
    pub const SliceAdapter = struct {

      /// Field of `std.debug.Coverage.String.SliceAdapter` with type `[]const u8`.
      string_bytes: []const u8,

      /// Call `std.debug.Coverage.String.SliceAdapter.eql(self: @This(), a_slice: []const u8, b: String, b_index: usize)`. The result type is `bool`.
      pub fn eql(self: @This(), a_slice: []const u8, b: String, b_index: usize) bool { unreachable; }

      /// Call `std.debug.Coverage.String.SliceAdapter.hash(self: @This(), a: []const u8)`. The result type is `u32`.
      pub fn hash(self: @This(), a: []const u8) u32 { unreachable; }
    };
  };

  /// The `std.debug.Coverage.SourceLocation` struct in `std.debug.Coverage`.
  pub const SourceLocation = struct {

    /// Field of `std.debug.Coverage.SourceLocation` with type `File.Index`.
    file: File.Index,

    /// Field of `std.debug.Coverage.SourceLocation` with type `u32`.
    line: u32,

    /// Field of `std.debug.Coverage.SourceLocation` with type `u32`.
    column: u32,

    /// Use `std.debug.Coverage.SourceLocation.invalid` from `std.debug.Coverage.SourceLocation`. See `Coverage.zig` for the target-specific definition.
    pub const invalid: SourceLocation = undefined;
  };

  /// The `std.debug.Coverage.File` struct in `std.debug.Coverage`.
  pub const File = struct {

    /// Field of `std.debug.Coverage.File` with type `u32`.
    directory_index: u32,

    /// Field of `std.debug.Coverage.File` with type `String`.
    basename: String,

    /// The `std.debug.Coverage.File.Index` enum in `std.debug.Coverage.File`.
    pub const Index = enum {

      /// Use `.invalid` when a `std.debug.Coverage.File.Index` value is expected.
      invalid,
    };

    /// The `std.debug.Coverage.File.MapContext` struct in `std.debug.Coverage.File`.
    pub const MapContext = struct {

      /// Field of `std.debug.Coverage.File.MapContext` with type `[]const u8`.
      string_bytes: []const u8,

      /// Call `std.debug.Coverage.File.MapContext.hash(self: MapContext, a: File)`. The result type is `u32`.
      pub fn hash(self: MapContext, a: File) u32 { unreachable; }

      /// Call `std.debug.Coverage.File.MapContext.eql(self: MapContext, a: File, b: File, b_index: usize)`. The result type is `bool`.
      pub fn eql(self: MapContext, a: File, b: File, b_index: usize) bool { unreachable; }
    };

    /// The `std.debug.Coverage.File.SliceAdapter` struct in `std.debug.Coverage.File`.
    pub const SliceAdapter = struct {

      /// Field of `std.debug.Coverage.File.SliceAdapter` with type `[]const u8`.
      string_bytes: []const u8,

      /// The `std.debug.Coverage.File.SliceAdapter.Entry` struct in `std.debug.Coverage.File.SliceAdapter`.
      pub const Entry = struct {

        /// Field of `std.debug.Coverage.File.SliceAdapter.Entry` with type `u32`.
        directory_index: u32,

        /// Field of `std.debug.Coverage.File.SliceAdapter.Entry` with type `[]const u8`.
        basename: []const u8,
      };

      /// Call `std.debug.Coverage.File.SliceAdapter.hash(self: @This(), a: Entry)`. The result type is `u32`.
      pub fn hash(self: @This(), a: Entry) u32 { unreachable; }

      /// Call `std.debug.Coverage.File.SliceAdapter.eql(self: @This(), a: Entry, b: File, b_index: usize)`. The result type is `bool`.
      pub fn eql(self: @This(), a: Entry, b: File, b_index: usize) bool { unreachable; }
    };
  };

  /// Call `std.debug.Coverage.deinit(cov: *Coverage, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(cov: *Coverage, gpa: Allocator) void { unreachable; }

  /// Call `std.debug.Coverage.fileAt(cov: *Coverage, index: File.Index)`. The result type is `*File`.
  pub fn fileAt(cov: *Coverage, index: File.Index) *File { unreachable; }

  /// Call `std.debug.Coverage.stringAt(cov: *Coverage, index: String)`. The result type is `[:0]const u8`.
  pub fn stringAt(cov: *Coverage, index: String) [:0]const u8 { unreachable; }

  /// Use `std.debug.Coverage.ResolveAddressesDwarfError` from `std.debug.Coverage`. Defined as `Dwarf.ScanError || Io.Cancelable`.
  pub const ResolveAddressesDwarfError = Dwarf.ScanError || Io.Cancelable;

  /// Call `std.debug.Coverage.resolveAddressesDwarf(cov: *Coverage, gpa: Allocator, io: Io, endian: std.builtin.Endian, sorted_pc_addrs: []const u64, output: []SourceLocation, d: *Dwarf)`. The result type is `ResolveAddressesDwarfError!void`.
  pub fn resolveAddressesDwarf(cov: *Coverage, gpa: Allocator, io: Io, endian: std.builtin.Endian, sorted_pc_addrs: []const u64, output: []SourceLocation, d: *Dwarf) ResolveAddressesDwarfError!void { unreachable; }

  /// Call `std.debug.Coverage.addStringAssumeCapacity(cov: *Coverage, s: []const u8)`. The result type is `String`.
  pub fn addStringAssumeCapacity(cov: *Coverage, s: []const u8) String { unreachable; }
};
