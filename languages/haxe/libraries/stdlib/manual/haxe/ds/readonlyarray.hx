import haxe.ds.ReadOnlyArray;

/** ReadOnlyArray is an abstract over an ordinary Array which only exposes APIs that don't modify the instance, hence "read-only". */
class ReadOnlyArray {

  /** The length of this Array. */
  static var length: Int

  /** Returns a new Array by appending the elements of a to the elements of this Array. */
  static function concat(this:Array<T>, a:ReadOnlyArray<T>): Array<T>

}
