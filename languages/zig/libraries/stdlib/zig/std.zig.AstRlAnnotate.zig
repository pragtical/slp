const std = @import("std");

/// AstRlAnnotate is a simple pass which runs over the AST before AstGen to
/// determine which expressions require result locations.
///
/// In some cases, AstGen can choose whether to provide a result pointer or to
/// just use standard `break` instructions from a block. The latter choice can
/// result in more efficient ZIR and runtime code, but does not allow for RLS to
/// occur. Thus, we want to provide a real result pointer (from an alloc) only
/// when necessary.
///
/// To achieve this, we need to determine which expressions require a result
/// pointer. This pass is responsible for analyzing all syntax forms which may
/// provide a result location and, if sub-expressions consume this result
/// pointer non-trivially (e.g. writing through field pointers), marking the
/// node as requiring a result location.
pub const AstRlAnnotate = struct {

  /// Use `std.zig.AstRlAnnotate.RlNeededSet` from `std.zig.AstRlAnnotate`. Defined as `AutoHashMapUnmanaged(Ast.Node.Index, void)`.
  pub const RlNeededSet = AutoHashMapUnmanaged(Ast.Node.Index, void);

  /// Call `std.zig.AstRlAnnotate.annotate(gpa: Allocator, arena: Allocator, tree: Ast)`. The result type is `Allocator.Error!RlNeededSet`.
  pub fn annotate(gpa: Allocator, arena: Allocator, tree: Ast) Allocator.Error!RlNeededSet { unreachable; }
};
