import haxe.macro.Expr;

/** Represents a node in the AST. */
class Expr {

  /** Use `Expr.pos:Position` in the `haxe.macro.Expr` API. */
  var pos: Position

  /** Use `Expr.expr:ExprDef` in the `haxe.macro.Expr` API. */
  var expr: ExprDef

}
