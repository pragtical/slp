import haxe.EnumFlags;

/** A typed interface for bit flags. This is not a real object, only a typed interface for an actual Int. Each flag can be tested/set with the corresponding enum instance. Up to 32 flags can be stored that way. */
class EnumFlags {

  /** Checks if the index of enum instance v is set. */
  static function has(this:Int, v:T): Bool

  /** Convert a integer bitflag into a typed one (this is a no-op, it does not have any impact on speed). */
  static function ofInt<T>(i:Int): EnumFlags<T>

  /** Sets the index of enum instance v. */
  static function set(this:Int, v:T): Void

  /** Depending on the value of condition sets (condition=true) or unsets (condition=false) the index of enum instance v. */
  static function setTo(this:Int, v:T, condition:Bool): Void

  /** Convert the typed bitflag into the corresponding int value (this is a no-op, it doesn't have any impact on speed). */
  static function toInt(this:Int): Int

  /** Unsets the index of enum instance v. */
  static function unset(this:Int, v:T): Void

}
