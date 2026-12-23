import haxe.macro.Expr.Unop;

/** A unary operator. */
enum Unop {

  /** Match the `OpIncrement` case of `Unop` in a switch expression. */
  OpIncrement;

  /** Match the `OpDecrement` case of `Unop` in a switch expression. */
  OpDecrement;

  /** Match the `OpNot` case of `Unop` in a switch expression. */
  OpNot;

  /** Match the `OpNeg` case of `Unop` in a switch expression. */
  OpNeg;

  /** Match the `OpNegBits` case of `Unop` in a switch expression. */
  OpNegBits;

  /** Match the `OpSpread` case of `Unop` in a switch expression. */
  OpSpread;

}
