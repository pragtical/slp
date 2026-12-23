import haxe.macro.Expr.Constant;

/** Represents a constant. */
enum Constant {

  /** Represents an integer literal. */
  CInt(v:String, s:String);

  /** Represents a float literal. */
  CFloat(f:String, s:String);

  /** Represents a string literal. */
  CString(s:String, kind:StringLiteralKind);

  /** Represents an identifier. */
  CIdent(s:String);

  /** Represents a regular expression literal. */
  CRegexp(r:String, opt:String);

}
