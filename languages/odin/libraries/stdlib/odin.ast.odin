import "core:odin/ast"

// Use `import "core:odin/ast"` for AST support. The module provides `clone_array`, `clone_decl`, `clone_dynamic_array` and `clone_expr`.
package odin_ast
  // Clone array for `odin.ast`. When `len(array) == 0`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/clone.odin#L47)
  clone_array :: proc(array: $A/[]^$T) -> A
  // Clone decl for `odin.ast`. Delegates to `cast(^Decl)clone_node(node)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/clone.odin#L75)
  clone_decl :: proc(node: ^Decl) -> ^Decl
  // Clone dynamic array for `odin.ast`. When `len(array) == 0`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/clone.odin#L58)
  clone_dynamic_array :: proc(array: $A/[dynamic]^$T) -> A
  // Clone expr for `odin.ast`. Delegates to `cast(^Expr)clone_node(node)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/clone.odin#L69)
  clone_expr :: proc(node: ^Expr) -> ^Expr
  // Clone node for `odin.ast`. Usage: `odin_ast.clone_node(node)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/clone.odin#L78)
  clone_node :: proc(node: ^Node) -> ^Node
  // Clone stmt for `odin.ast`. Delegates to `cast(^Stmt)clone_node(node)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/clone.odin#L72)
  clone_stmt :: proc(node: ^Stmt) -> ^Stmt

  // inspect traverses an AST in depth-first order It starts by calling f(node), and node must be non-nil If f returns true, inspect invokes f recursively for each of the non-nil children of node, followed by a call of f(nil)
  inspect :: proc(node: ^Node, f: proc(^Node) -> bool)
  // Returns `new(T, pos, end != nil ? end.end : pos)`.
  new_from_pos_and_end_node :: proc($T: typeid, pos: tokenizer.Pos, end: ^Node) -> ^T
  // New from positions for `odin.ast`. When `err != nil`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/clone.odin#L10)
  new_from_positions :: proc($T: typeid, pos, end: tokenizer.Pos) -> ^T
  // Strip or return expr for `odin.ast`. Usage: `odin_ast.strip_or_return_expr(expr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/ast/ast.odin#L547)
  strip_or_return_expr :: proc(expr: ^Expr) -> (val: ^Expr)

  // Other things
  unparen_expr :: proc(expr: ^Expr) -> (val: ^Expr)

  // walk traverses an AST in depth-first order: It starts by calling v.visit(v, node), and node must not be nil If the visitor returned by v.visit(v, node) is not nil, walk is invoked recursively with the new visitor for each of the non-nil children of node, followed by a call of the new visit procedure
  walk :: proc(v: ^Visitor, node: ^Node)
