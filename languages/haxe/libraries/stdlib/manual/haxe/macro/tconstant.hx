import haxe.macro.Type.TConstant;

/** Represents typed constant. */
enum TConstant {

  /** An Int literal. */
  TInt(i:Int);

  /** A Float literal, represented as String to avoid precision loss. */
  TFloat(s:String);

  /** A String literal. */
  TString(s:String);

  /** A Bool literal. */
  TBool(b:Bool);

  /** The constant null. */
  TNull;

  /** The constant this. */
  TThis;

  /** The constant super. */
  TSuper;

}
