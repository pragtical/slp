import haxe.macro.ExprTools;
/** This class provides some utility methods to work with expressions. It is best used through 'using haxe.macro.ExprTools' syntax and then provides additional methods on haxe.macro.Expr instances. */
class ExprTools {

  /** Converts expression `e` to a human-readable String representation. */
  static function toString(e:Expr): String

  /** Calls function `f` on each sub-expression of `e`. */
  static function iter(e:Expr, f:Expr->Void): Void

  /** Transforms the sub-expressions of `e` by calling `f` on each of them. */
  static function map(e:Expr, f:Expr->Expr): Expr

  /** Returns the value `e` represents. */
  static function getValue(e:Expr): Dynamic
}
