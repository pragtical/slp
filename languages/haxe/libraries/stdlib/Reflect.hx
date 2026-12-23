/** The Reflect API is a way to manipulate values dynamically through an abstract interface in an untyped manner. Use with care. */
class Reflect {

  /** Tells if structure `o` has a field named `field`. */
  static function hasField(o:Dynamic, field:String): Bool

  /** Returns the value of the field named `field` on object `o`. */
  static function field(o:Dynamic, field:String): Dynamic

  /** Sets the field named `field` of object `o` to value `value`. */
  static function setField(o:Dynamic, field:String, value:Dynamic): Void

  /** Returns the value of the field named `field` on object `o`, taking property getter functions into account. */
  static function getProperty(o:Dynamic, field:String): Dynamic

  /** Sets the field named `field` of object `o` to value `value`, taking property setter functions into account. */
  static function setProperty(o:Dynamic, field:String, value:Dynamic): Void

  /** Call a method `func` with the given arguments `args`. */
  static function callMethod(o:Dynamic, func:haxe.Constraints.Function, args:Array<Dynamic>): Dynamic

  /** Returns the fields of structure `o`. */
  static function fields(o:Dynamic): Array<String>

  /** Returns true if `f` is a function, false otherwise. */
  static function isFunction(f:Dynamic): Bool

  /** Compares the functions `f1` and `f2`. */
  static function compareMethods(f1:Dynamic, f2:Dynamic): Bool

  /** Tells if `v` is an object. */
  static function isObject(v:Dynamic): Bool

  /** Tells if `v` is an enum value. */
  static function isEnumValue(v:Dynamic): Bool

  /** Removes the field named `field` from structure `o`. */
  static function deleteField(o:Dynamic, field:String): Bool
}
