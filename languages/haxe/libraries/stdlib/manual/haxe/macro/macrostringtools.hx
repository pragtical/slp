import haxe.macro.MacroStringTools;

/** This class provides some utility methods to work with strings in macro context. */
class MacroStringTools {

  /** Available on macro */
  static function formatString(s:String, pos:Position): Expr

  /** Available on macro */
  static function isFormatExpr(e:ExprOf<String>): Bool

  /** Use `MacroStringTools.toComplex(path:String):ComplexType` in the `haxe.macro.MacroStringTools` API. */
  static function toComplex(path:String): ComplexType

  /** Converts a path given by package pack and name name to a String separated by dots. */
  static function toDotPath(pack:Array<String>, name:String): String

  /** Converts an array of Strings sl to a field expression. */
  static function toFieldExpr(sl:Array<String>, ?pos:Position): Expr

}
