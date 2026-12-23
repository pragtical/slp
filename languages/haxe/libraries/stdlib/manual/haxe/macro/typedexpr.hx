import haxe.macro.Type.TypedExpr;

/** Represents a typed AST node. */
class TypedExpr {

  /** Use `TypedExpr.t:Type` in the `haxe.macro.Type.TypedExpr` API. */
  var t: Type

  /** Use `TypedExpr.pos:Position` in the `haxe.macro.Type.TypedExpr` API. */
  var pos: Position

  /** Use `TypedExpr.expr:TypedExprDef` in the `haxe.macro.Type.TypedExpr` API. */
  var expr: TypedExprDef

}
