/** The Reflect API is a way to manipulate values dynamically through an abstract interface in an untyped manner. Use with care. */
class Reflect {

  /** Call a method func with the given arguments args. */
  static function callMethod(o:Dynamic, func:Function, args:Array<Dynamic>): Dynamic

  /** Compares a and b. */
  static function compare<T>(a:T, b:T): Int

  /** Compares the functions f1 and f2. */
  static function compareMethods(f1:Dynamic, f2:Dynamic): Bool

  /** Copies the fields of structure o. */
  static function copy<T>(o:Null<T>): Null<T>

  /** Removes the field named field from structure o. */
  static function deleteField(o:Dynamic, field:String): Bool

  /** Returns the value of the field named field on object o. */
  static function field(o:Dynamic, field:String): Dynamic

  /** Returns the fields of structure o. */
  static function fields(o:Dynamic): Array<String>

  /** Returns the value of the field named field on object o, taking property getter functions into account. */
  static function getProperty(o:Dynamic, field:String): Dynamic

  /** Tells if structure o has a field named field. */
  static function hasField(o:Dynamic, field:String): Bool

  /** Tells if v is an enum value. */
  static function isEnumValue(v:Dynamic): Bool

  /** Returns true if f is a function, false otherwise. */
  static function isFunction(f:Dynamic): Bool

  /** Tells if v is an object. */
  static function isObject(v:Dynamic): Bool

  /** Use `Reflect.makeVarArgs(f:Array<Dynamic> -> Dynamic):Dynamic` in the `Reflect` API. */
  static function makeVarArgs(f:Array<Dynamic> -> Dynamic): Dynamic

  /** Transform a function taking an array of arguments into a function that can be called with any number of arguments. */
  static function makeVarArgs(f:Array<Dynamic> -> Void): Dynamic

  /** Sets the field named field of object o to value value. */
  static function setField(o:Dynamic, field:String, value:Dynamic): Void

  /** Sets the field named field of object o to value value, taking property setter functions into account. */
  static function setProperty(o:Dynamic, field:String, value:Dynamic): Void

}
