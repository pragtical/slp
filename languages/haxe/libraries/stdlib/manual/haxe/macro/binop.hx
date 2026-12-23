import haxe.macro.Expr.Binop;

/** A binary operator. */
enum Binop {

  /** Match the `OpAdd` case of `Binop` in a switch expression. */
  OpAdd;

  /** Match the `OpMult` case of `Binop` in a switch expression. */
  OpMult;

  /** Match the `OpDiv` case of `Binop` in a switch expression. */
  OpDiv;

  /** Match the `OpSub` case of `Binop` in a switch expression. */
  OpSub;

  /** Match the `OpAssign` case of `Binop` in a switch expression. */
  OpAssign;

  /** Match the `OpEq` case of `Binop` in a switch expression. */
  OpEq;

  /** Match the `OpNotEq` case of `Binop` in a switch expression. */
  OpNotEq;

  /** Match the `OpGt` case of `Binop` in a switch expression. */
  OpGt;

  /** Match the `OpGte` case of `Binop` in a switch expression. */
  OpGte;

  /** Match the `OpLt` case of `Binop` in a switch expression. */
  OpLt;

  /** Match the `OpLte` case of `Binop` in a switch expression. */
  OpLte;

  /** Match the `OpAnd` case of `Binop` in a switch expression. */
  OpAnd;

  /** Match the `OpOr` case of `Binop` in a switch expression. */
  OpOr;

  /** Match the `OpXor` case of `Binop` in a switch expression. */
  OpXor;

  /** Match the `OpBoolAnd` case of `Binop` in a switch expression. */
  OpBoolAnd;

  /** Match the `OpBoolOr` case of `Binop` in a switch expression. */
  OpBoolOr;

  /** Match the `OpShl` case of `Binop` in a switch expression. */
  OpShl;

  /** Match the `OpShr` case of `Binop` in a switch expression. */
  OpShr;

  /** Match the `OpUShr` case of `Binop` in a switch expression. */
  OpUShr;

  /** Match the `OpMod` case of `Binop` in a switch expression. */
  OpMod;

  /** Construct a `Binop` value with `OpAssignOp(op:Binop)`. */
  OpAssignOp(op:Binop);

  /** Match the `OpInterval` case of `Binop` in a switch expression. */
  OpInterval;

  /** Match the `OpArrow` case of `Binop` in a switch expression. */
  OpArrow;

  /** Match the `OpIn` case of `Binop` in a switch expression. */
  OpIn;

  /** Match the `OpNullCoal` case of `Binop` in a switch expression. */
  OpNullCoal;

}
