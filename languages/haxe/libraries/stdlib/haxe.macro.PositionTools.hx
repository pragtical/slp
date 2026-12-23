import haxe.macro.PositionTools;
/** Build and inspect source positions in macros, for example when reporting an error at a particular expression. */
class PositionTools {

  /** Returns the `Position` where the caller of `here` is. */
  static function here(): ExprOf<Position>

  /** Like `Context.makePosition`, except this method is available on all platforms. */
  static function make(inf:{min:Int, max:Int, file:String}): Position

  /** Converts a `haxe.macro.Position` to a `haxe.display.Position.Location`. */
  static function toLocation(p:Position): Location

  /** Returns a copy of a `haxe.macro.Position`, with `pmax` set to `pmin`. */
  static function toZeroRange(p:Position): Position
}
