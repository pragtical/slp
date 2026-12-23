/** An abstract type that represents any enum value. See Type for the Haxe Reflection API. */
class EnumValue {

  /** Matches enum instance e against pattern pattern, returning true if matching succeeded and false otherwise. */
  static function match(this:EnumValue, pattern:Dynamic): Bool

}
