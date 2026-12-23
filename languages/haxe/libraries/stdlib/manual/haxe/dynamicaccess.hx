import haxe.DynamicAccess;

/** DynamicAccess is an abstract type for working with anonymous structures that are intended to hold collections of objects by the string key. */
class DynamicAccess {

  /** Returns a shallow copy of the structure */
  static function copy(this:Dynamic<T>): DynamicAccess<T>

  /** Tells if the structure contains a specified key. */
  static function exists(this:Dynamic<T>, key:String): Bool

  /** Returns a value by specified key. */
  static function get(this:Dynamic<T>, key:String): Null<T>

  /** Returns an Iterator over the values of this DynamicAccess. */
  static function iterator(this:Dynamic<T>): DynamicAccessIterator<T>

  /** Returns an Iterator over the keys and values of this DynamicAccess. */
  static function keyValueIterator(this:Dynamic<T>): DynamicAccessKeyValueIterator<T>

  /** Returns an array of keys in a structure. */
  static function keys(this:Dynamic<T>): Array<String>

  /** Removes a specified key from the structure. */
  static function remove(this:Dynamic<T>, key:String): Bool

  /** Sets a value for a specified key. */
  static function set(this:Dynamic<T>, key:String, value:T): T

}
