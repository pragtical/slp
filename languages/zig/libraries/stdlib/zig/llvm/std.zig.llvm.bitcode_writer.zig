const std = @import("std");

/// Access `std.zig.llvm.bitcode_writer` after `const std = @import("std");`.
pub const bitcode_writer = struct {

  /// The `std.zig.llvm.bitcode_writer.AbbrevOp` union in `std.zig.llvm.bitcode_writer`.
  pub const AbbrevOp = union {
  };

  /// Use `std.zig.llvm.bitcode_writer.Error` from `std.zig.llvm.bitcode_writer`. Defined as `error{OutOfMemory}`.
  pub const Error = error{OutOfMemory};

  /// Call `std.zig.llvm.bitcode_writer.BitcodeWriter(comptime types: []const type)`. The result type is `type`.
  pub fn BitcodeWriter(comptime types: []const type) type { unreachable; }
};
