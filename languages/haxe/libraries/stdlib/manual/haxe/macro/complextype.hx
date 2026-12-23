import haxe.macro.Expr.ComplexType;

/** Represents a type syntax in the AST. */
enum ComplexType {

  /** Represents the type path. */
  TPath(p:TypePath);

  /** Represents a function type. */
  TFunction(args:Array<ComplexType>, ret:ComplexType);

  /** Represents an anonymous structure type. */
  TAnonymous(fields:Array<Field>);

  /** Represents parentheses around a type, e.g. the (Int -> Void) part in (Int -> Void) -> String. */
  TParent(t:ComplexType);

  /** Represents typedef extensions > Iterable<T>. The array p holds the type paths to the given types. */
  TExtend(p:Array<TypePath>, fields:Array<Field>);

  /** Represents an optional type. */
  TOptional(t:ComplexType);

  /** Represents a type with a name. */
  TNamed(n:String, t:ComplexType);

  /** Represents an intersection type T1 & T2 & ... & TN. */
  TIntersection(tl:Array<ComplexType>);

}
