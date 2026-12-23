import haxe.macro.TypedExprTools;

/** This class provides some utility methods to work with typed expressions. It is best used through 'using haxe.macro.TypedExprTools' syntax and then provides additional methods on haxe.macro.TypedExpr instances. */
class TypedExprTools {

  /** Calls function f on each sub-expression of e. */
  static function iter(e:TypedExpr, f:TypedExpr -> Void): Void

  /** Transforms the sub-expressions of e by calling f on each of them. */
  static function map(e:TypedExpr, f:TypedExpr -> TypedExpr): TypedExpr

  /** Transforms the sub-expressions of e by calling f on each of them. Additionally, types are mapped using ft and variables are mapped using fv. */
  static function mapWithType(e:TypedExpr, f:TypedExpr -> TypedExpr, ft:Type -> Type, fv:TVar -> TVar): TypedExpr

  /** Available on macro */
  static function toString(t:TypedExpr, pretty:Bool = false): String

}
