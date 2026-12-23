import haxe.Rest;

/** A special type that represents a "rest" function argument. */
class Rest {

  /** Amount of arguments passed as rest arguments */
  static var length: Int

  /** Create a new rest arguments collection by appending item to this one. */
  static function append(this:NativeRest<T>, item:T): Rest<T>

  /** Use `Rest.iterator(this:NativeRest<T>):RestIterator<T>` in the `haxe.Rest` API. */
  static function iterator(this:NativeRest<T>): RestIterator<T>

  /** Use `Rest.keyValueIterator(this:NativeRest<T>):RestKeyValueIterator<T>` in the `haxe.Rest` API. */
  static function keyValueIterator(this:NativeRest<T>): RestKeyValueIterator<T>

  /** Create rest arguments using contents of array. */
  static function of<T>(array:Array<T>): Rest<T>

  /** Create a new rest arguments collection by prepending this one with item. */
  static function prepend(this:NativeRest<T>, item:T): Rest<T>

  /** Creates an array containing all the values of rest arguments. */
  static function toArray(this:NativeRest<T>): Array<T>

  /** Use `Rest.toString(this:NativeRest<T>):String` in the `haxe.Rest` API. */
  static function toString(this:NativeRest<T>): String

}
