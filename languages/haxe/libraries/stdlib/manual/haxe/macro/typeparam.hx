import haxe.macro.Expr.TypeParam;

/** Represents a concrete type parameter in the AST. */
enum TypeParam {

  /** Construct a `TypeParam` value with `TPType(t:ComplexType)`. */
  TPType(t:ComplexType);

  /** Construct a `TypeParam` value with `TPExpr(e:Expr)`. */
  TPExpr(e:Expr);

}
