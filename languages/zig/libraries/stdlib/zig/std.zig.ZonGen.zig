const std = @import("std");

/// Ingests an `Ast` and produces a `Zoir`.
pub const ZonGen = struct {

  /// The `std.zig.ZonGen.Options` struct in `std.zig.ZonGen`.
  pub const Options = struct {

    /// When false, string literals are not parsed. `string_literal` nodes will contain empty
    /// strings, and errors that normally occur during string parsing will not be raised.
    ///
    /// `parseStrLit` and `strLitSizeHint` may be used to parse string literals after the fact.
    parse_str_lits: bool,
  };

  /// Call `std.zig.ZonGen.generate(gpa: Allocator, tree: Ast, options: Options)`. The result type is `Allocator.Error!Zoir`.
  pub fn generate(gpa: Allocator, tree: Ast, options: Options) Allocator.Error!Zoir { unreachable; }

  /// Estimates the size of a string node without parsing it.
  pub fn strLitSizeHint(tree: *const Ast, node: Ast.Node.Index) usize { unreachable; }

  /// Parses the given node as a string literal.
  pub fn parseStrLit(tree: *const Ast, node: Ast.Node.Index, writer: *Writer) Writer.Error!std.zig.string_literal.Result { unreachable; }
};
