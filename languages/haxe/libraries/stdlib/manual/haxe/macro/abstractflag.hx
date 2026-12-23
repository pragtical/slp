import haxe.macro.Expr.AbstractFlag;

/** Represents an abstract flag. */
enum AbstractFlag {

  /** Match the `AbEnum` case of `AbstractFlag` in a switch expression. */
  AbEnum;

  /** Indicates that this abstract can be assigned from ct. This flag can be added several times to add multiple "from" types. */
  AbFrom(ct:ComplexType);

  /** Indicates that this abstract can be assigned to ct. This flag can be added several times to add multiple "to" types. */
  AbTo(ct:ComplexType);

}
