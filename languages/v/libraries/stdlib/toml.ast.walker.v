// Use `import toml.ast.walker` for walker support. The module provides `inspect`, `walk`, `walk_and_modify` and `Modifier`.
module walker

  // visit calls the inspector callback on the specified Value node.
  pub fn (s Inspector) visit(value &ast.Value) !

  // inspect traverses and checks the AST Value node on a depth-first order and based on the data given
  pub fn inspect(value &ast.Value, data voidptr, inspector_callback InspectorFn) !

  // walk traverses the AST using the given visitor
  pub fn walk(visitor Visitor, value &ast.Value) !

  // walk_and_modify traverses the AST using the given modifier and lets the visitor
  // modify the contents.
  pub fn walk_and_modify(modifier Modifier, mut value ast.Value) !

  // Modifier defines a modify method which is invoked by the walker on each Value node it encounters.
  pub interface Modifier

  // Visitor defines a visit method which is invoked by the walker on each Value node it encounters.
  pub interface Visitor
  // Represents inspector function in `toml.ast.walker`. Pass to `walker.inspect()`.
  pub type InspectorFn
