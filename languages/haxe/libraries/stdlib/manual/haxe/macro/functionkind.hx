import haxe.macro.Expr.FunctionKind;

/** Represents function kind in the AST */
enum FunctionKind {

  /** Anonymous function */
  FAnonymous;

  /** Named function */
  FNamed(name:String, inlined:Bool);

  /** Arrow function */
  FArrow;

}
