const std = @import("std");

/// Access `std.zig.Ast.Render` after `const std = @import("std");`.
pub const Render = struct {

  /// Use `std.zig.Ast.Render.Error` from `std.zig.Ast.Render`. See `Render.zig` for the target-specific definition.
  pub const Error = undefined;

  /// The `std.zig.Ast.Render.Fixups` struct in `std.zig.Ast.Render`.
  pub const Fixups = struct {

    /// The key is the mut token (`var`/`const`) of the variable declaration
    /// that should have a `_ = foo;` inserted afterwards.
    unused_var_decls: std.AutoHashMapUnmanaged(Ast.TokenIndex, void),

    /// The functions in this unordered set of AST fn decl nodes will render
    /// with a function body of `@trap()` instead, with all parameters
    /// discarded.
    gut_functions: std.AutoHashMapUnmanaged(Ast.Node.Index, void),

    /// These global declarations will be omitted.
    omit_nodes: std.AutoHashMapUnmanaged(Ast.Node.Index, void),

    /// These expressions will be replaced with the string value.
    replace_nodes_with_string: std.AutoHashMapUnmanaged(Ast.Node.Index, []const u8),

    /// The string value will be inserted directly after the node.
    append_string_after_node: std.AutoHashMapUnmanaged(Ast.Node.Index, []const u8),

    /// These nodes will be replaced with a different node.
    replace_nodes_with_node: std.AutoHashMapUnmanaged(Ast.Node.Index, Ast.Node.Index),

    /// Change all identifier names matching the key to be value instead.
    rename_identifiers: std.array_hash_map.String([]const u8),

    /// All `@import` builtin calls which refer to a file path will be prefixed
    /// with this path.
    rebase_imported_paths: ?[]const u8,

    /// Call `std.zig.Ast.Render.Fixups.count(f: Fixups)`. The result type is `usize`.
    pub fn count(f: Fixups) usize { unreachable; }

    /// Call `std.zig.Ast.Render.Fixups.clearRetainingCapacity(f: *Fixups)`. The result type is `void`.
    pub fn clearRetainingCapacity(f: *Fixups) void { unreachable; }

    /// Call `std.zig.Ast.Render.Fixups.deinit(f: *Fixups, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(f: *Fixups, gpa: Allocator) void { unreachable; }
  };

  /// Call `std.zig.Ast.Render.renderTree(gpa: Allocator, w: *Writer, tree: Ast, fixups: Fixups)`. The result type is `Error!void`.
  pub fn renderTree(gpa: Allocator, w: *Writer, tree: Ast, fixups: Fixups) Error!void { unreachable; }
};
