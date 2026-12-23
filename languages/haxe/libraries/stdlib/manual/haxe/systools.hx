import haxe.SysTools;

/** Import `haxe.SysTools` to access its members. */
class SysTools {

  /** Character codes of the characters that will be escaped by quoteWinArg(_, true). */
  static var winMetaCharacters: ReadOnlyArray<Int> = [" ".code, "(".code, ")".code, "%".code, "!".code, "^".code, "\"".code, "<".code, ">".code, "&".code, "|".code, "\n".code, "\r".code, ",".code, ";".code]

  /** Returns a String that can be used as a single command line argument on Unix. The input will be quoted, or escaped if necessary. */
  static function quoteUnixArg(argument:String): String

  /** Returns a String that can be used as a single command line argument on Windows. The input will be quoted, or escaped if necessary, such that the output will be parsed as a single argument using the rule specified in http://msdn.microsoft.com/en-us/library/ms880421 */
  static function quoteWinArg(argument:String, escapeMetaCharacters:Bool): String

}
