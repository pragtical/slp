import haxe.xml.Check.Filter;

/** Import `haxe.xml.Check.Filter` to access its members. */
enum Filter {

  /** Match the `FInt` case of `Filter` in a switch expression. */
  FInt;

  /** Match the `FBool` case of `Filter` in a switch expression. */
  FBool;

  /** Construct a `Filter` value with `FEnum(values:Array<String>)`. */
  FEnum(values:Array<String>);

  /** Construct a `Filter` value with `FReg(matcher:EReg)`. */
  FReg(matcher:EReg);

}
