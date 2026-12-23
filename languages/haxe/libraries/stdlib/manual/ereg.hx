/** The EReg class represents regular expressions. */
class EReg {

  /** Escape the string s for use as a part of regular expression. */
  static function escape(s:String): String

  /** Creates a new regular expression with pattern r and modifiers opt. */
  function new(r:String, opt:String): Void

  /** Calls the function f for the substring of s which this EReg matches and replaces that substring with the result of f call. */
  function map(s:String, f:EReg -> String): String

  /** Tells if this regular expression matches String s. */
  function match(s:String): Bool

  /** Tells if this regular expression matches a substring of String s. */
  function matchSub(s:String, pos:Int, len:Int = -1): Bool

  /** Returns the matched sub-group n of this EReg. */
  function matched(n:Int): String

  /** Returns the part to the left of the last matched substring. */
  function matchedLeft(): String

  /** Returns the position and length of the last matched substring, within the String which was last used as argument to this.match or this.matchSub. */
  function matchedPos(): {pos:Int, len:Int}

  /** Returns the part to the right of the last matched substring. */
  function matchedRight(): String

  /** Replaces the first substring of s which this EReg matches with by. */
  function replace(s:String, by:String): String

  /** Splits String s at all substrings this EReg matches. */
  function split(s:String): Array<String>

}
