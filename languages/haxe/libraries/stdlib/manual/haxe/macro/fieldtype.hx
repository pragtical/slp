import haxe.macro.Expr.FieldType;

/** Represents the field type in the AST. */
enum FieldType {

  /** Represents a variable field type. */
  FVar(t:Null<ComplexType>, e:Null<Expr>);

  /** Represents a function field type. */
  FFun(f:Function);

  /** Represents a property with getter and setter field type. */
  FProp(get:String, set:String, t:ComplexType, e:Null<Expr>);

}
