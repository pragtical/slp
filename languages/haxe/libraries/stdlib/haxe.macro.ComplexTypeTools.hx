import haxe.macro.ComplexTypeTools;
/** This class provides some utility methods to work with AST-level types. It is best used through `using haxe.macro.ComplexTypeTools` syntax and then provides additional methods on `haxe.macro.ComplexType` instances. */
class ComplexTypeTools {

  /** Converts type `c` to a human-readable `String` representation. */
  static function toString(c:ComplexType): String

  /** Returns a type corresponding to `c`. */
  static function toType(c:ComplexType): Null<Type>
}
