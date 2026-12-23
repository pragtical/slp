import haxe.macro.ExprTools.ExprArrayTools;

/** This class provides functions on expression arrays for convenience. For a detailed reference on each method, see the documentation of ExprTools. */
class ExprArrayTools {

  /** Use `ExprArrayTools.iter(el:Array<Expr>, f:Expr -> Void):Void` in the `haxe.macro.ExprTools.ExprArrayTools` API. */
  static function iter(el:Array<Expr>, f:Expr -> Void): Void

  /** Use `ExprArrayTools.map(el:Array<Expr>, f:Expr -> Expr):Array<Expr>` in the `haxe.macro.ExprTools.ExprArrayTools` API. */
  static function map(el:Array<Expr>, f:Expr -> Expr): Array<Expr>

}
