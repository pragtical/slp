import haxe.ds.Vector;

/** A Vector is a storage of fixed size. It can be faster than Array on some targets, and is never slower. */
class Vector {

  /** Returns the length of this Vector. */
  static var length: Int

  /** Copies length of elements from src Vector, beginning at srcPos to dest Vector, beginning at destPos */
  static function blit<T>(src:Vector<T>, srcPos:Int, dest:Vector<T>, destPos:Int, len:Int): Void

  /** Returns a shallow copy of this Vector. */
  static function copy<T>(this:VectorData<T>): Vector<T>

  /** Sets all length elements of this Vector to value. */
  static function fill(this:VectorData<T>, value:T): Void

  /** Creates a new Vector by copying the elements of array. */
  static function fromArrayCopy<T>(array:Array<T>): Vector<T>

  /** Initializes a new Vector from data. */
  static function fromData<T>(data:VectorData<T>): Vector<T>

  /** Returns the value at index index. */
  static function get(this:VectorData<T>, index:Int): T

  /** Returns a string representation of this Vector, with sep separating each element. */
  static function join<T>(this:VectorData<T>, sep:String): String

  /** Creates a new Vector by applying function f to all elements of this. */
  static function map<S>(this:VectorData<T>, f:T -> S): Vector<S>

  /** Sets the value at index index to val. */
  static function set(this:VectorData<T>, index:Int, val:T): T

  /** Sorts this Vector according to the comparison function f, where f(x,y) returns 0 if x == y, a positive Int if x > y and a negative Int if x < y. */
  static function sort(this:VectorData<T>, f:(T, T) -> Int): Void

  /** Creates a new Array, copy the content from the Vector to it, and returns it. */
  static function toArray(this:VectorData<T>): Array<T>

  /** Extracts the data of this Vector. */
  static function toData(this:VectorData<T>): VectorData<T>

}
