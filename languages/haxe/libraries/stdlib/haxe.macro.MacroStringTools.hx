import haxe.macro.MacroStringTools;
/** This class provides some utility methods to work with strings in macro context. */
class MacroStringTools {

  /** Formats `String` `s` using the usual interpolation rules. */
  static function formatString(s:String, pos:Position): Expr

  /** Tells if `e` is a format string, i.e. uses single quotes `'` as delimiters. */
  static function isFormatExpr(e:ExprOf<String>): Bool

  /** Converts an array of Strings `sl` to a field expression. */
  static function toFieldExpr(sl:Array<String>, ?pos): Expr

  /** Converts a path given by package `pack` and name `name` to a `String` separated by dots. */
  static function toDotPath(pack:Array<String>, name:String): String
}
