import haxe.macro.Expr.DisplayKind;

/** Import `haxe.macro.Expr.DisplayKind` to access its members. */
enum DisplayKind {

  /** Match the `DKCall` case of `DisplayKind` in a switch expression. */
  DKCall;

  /** Match the `DKDot` case of `DisplayKind` in a switch expression. */
  DKDot;

  /** Match the `DKStructure` case of `DisplayKind` in a switch expression. */
  DKStructure;

  /** Match the `DKMarked` case of `DisplayKind` in a switch expression. */
  DKMarked;

  /** Construct a `DisplayKind` value with `DKPattern(outermost:Bool)`. */
  DKPattern(outermost:Bool);

}
