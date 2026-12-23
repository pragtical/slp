const std = @import("std");

/// Access `std.zig.llvm.BitcodeReader` after `const std = @import("std");`.
pub const BitcodeReader = struct {

  /// The `std.zig.llvm.BitcodeReader.Item` union in `std.zig.llvm.BitcodeReader`.
  pub const Item = union {

    /// Use `.start_block` when a `std.zig.llvm.BitcodeReader.Item` value is expected.
    start_block,

    /// Use `.record` when a `std.zig.llvm.BitcodeReader.Item` value is expected.
    record,

    /// Use `.end_block` when a `std.zig.llvm.BitcodeReader.Item` value is expected.
    end_block,
  };

  /// The `std.zig.llvm.BitcodeReader.Block` struct in `std.zig.llvm.BitcodeReader`.
  pub const Block = struct {

    /// Field of `std.zig.llvm.BitcodeReader.Block` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.zig.llvm.BitcodeReader.Block` with type `u32`.
    id: u32,

    /// Field of `std.zig.llvm.BitcodeReader.Block` with type `u32`.
    len: u32,
  };

  /// The `std.zig.llvm.BitcodeReader.Record` struct in `std.zig.llvm.BitcodeReader`.
  pub const Record = struct {

    /// Field of `std.zig.llvm.BitcodeReader.Record` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.zig.llvm.BitcodeReader.Record` with type `u32`.
    id: u32,

    /// Field of `std.zig.llvm.BitcodeReader.Record` with type `[]const u64`.
    operands: []const u64,

    /// Field of `std.zig.llvm.BitcodeReader.Record` with type `[]const u8`.
    blob: []const u8,
  };

  /// The `std.zig.llvm.BitcodeReader.InitOptions` struct in `std.zig.llvm.BitcodeReader`.
  pub const InitOptions = struct {

    /// Field of `std.zig.llvm.BitcodeReader.InitOptions` with type `*std.Io.Reader`.
    reader: *std.Io.Reader,

    /// Field of `std.zig.llvm.BitcodeReader.InitOptions` with type `bool`. Defaults to `false`.
    keep_names: bool,
  };

  /// Call `std.zig.llvm.BitcodeReader.init(allocator: std.mem.Allocator, options: InitOptions)`. The result type is `BitcodeReader`.
  pub fn init(allocator: std.mem.Allocator, options: InitOptions) BitcodeReader { unreachable; }

  /// Call `std.zig.llvm.BitcodeReader.deinit(bc: *BitcodeReader)`. The result type is `void`.
  pub fn deinit(bc: *BitcodeReader) void { unreachable; }

  /// Call `std.zig.llvm.BitcodeReader.checkMagic(bc: *BitcodeReader, magic: *const [4]u8)`. The result type is `!void`.
  pub fn checkMagic(bc: *BitcodeReader, magic: *const [4]u8) !void { unreachable; }

  /// Call `std.zig.llvm.BitcodeReader.next(bc: *BitcodeReader)`. The result type is `!?Item`.
  pub fn next(bc: *BitcodeReader) !?Item { unreachable; }

  /// Call `std.zig.llvm.BitcodeReader.skipBlock(bc: *BitcodeReader, block: Block)`. The result type is `!void`.
  pub fn skipBlock(bc: *BitcodeReader, block: Block) !void { unreachable; }
};
