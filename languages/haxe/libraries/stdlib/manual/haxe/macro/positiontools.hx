import haxe.macro.PositionTools;

/** Import `haxe.macro.PositionTools` to access its members. */
class PositionTools {

  /** Like Context.getPosInfos, except this method is available on all platforms. */
  static function getInfos(p:Position): {min:Int, max:Int, file:String}

  /** Returns the Position where the caller of here is. */
  static function here(): Position

  /** Like Context.makePosition, except this method is available on all platforms. */
  static function make(inf:{min:Int, max:Int, file:String}): Position

  /** Available on macro */
  static function toLocation(p:Position): Location

}
