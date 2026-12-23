import haxe.macro.Expr.Case;

/** Represents a switch case. */
class Case {

  /** Use `Case.values:Array<Expr>` in the `haxe.macro.Expr.Case` API. */
  var values: Array<Expr>

  /** Use `Case.guard:Null<Expr>` in the `haxe.macro.Expr.Case` API. */
  var guard: Null<Expr>

  /** Use `Case.expr:Null<Expr>` in the `haxe.macro.Expr.Case` API. */
  var expr: Null<Expr>

}
