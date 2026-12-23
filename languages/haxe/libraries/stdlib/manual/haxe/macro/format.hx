import haxe.macro.Format;

/** The actual macro implemented for Std.format */
class Format {

  /** Available on macro */
  static function format(estr:Expr): {pos:Position, expr:ExprDef}

}
