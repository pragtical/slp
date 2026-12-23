const std = @import("std");

/// Ingests an AST and produces ZIR code.
pub const AstGen = struct {

  /// Call `std.zig.AstGen.generate(gpa: Allocator, tree: Ast)`. The result type is `Allocator.Error!Zir`.
  pub fn generate(gpa: Allocator, tree: Ast) Allocator.Error!Zir { unreachable; }
};
