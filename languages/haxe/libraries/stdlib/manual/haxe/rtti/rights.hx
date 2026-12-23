import haxe.rtti.CType.Rights;

/** Represents the runtime rights of a type. */
enum Rights {

  /** Match the `RNormal` case of `Rights` in a switch expression. */
  RNormal;

  /** Match the `RNo` case of `Rights` in a switch expression. */
  RNo;

  /** Construct a `Rights` value with `RCall(m:String)`. */
  RCall(m:String);

  /** Match the `RMethod` case of `Rights` in a switch expression. */
  RMethod;

  /** Match the `RDynamic` case of `Rights` in a switch expression. */
  RDynamic;

  /** Match the `RInline` case of `Rights` in a switch expression. */
  RInline;

}
