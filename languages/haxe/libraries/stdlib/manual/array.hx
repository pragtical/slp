/** An Array is a storage for values. You can access it using indexes or with its API. */
class Array {

  /** Creates a new Array. */
  function new(): Void

  /** The length of this Array. */
  var length: Int

  /** Returns a new Array by appending the elements of a to the elements of this Array. */
  function concat(a:Array<T>): Array<T>

  /** Returns whether this Array contains x. */
  function contains(x:T): Bool

  /** Returns a shallow copy of this Array. */
  function copy(): Array<T>

  /** Returns an Array containing those elements of this for which f returned true. */
  function filter(f:T -> Bool): Array<T>

  /** Returns position of the first occurrence of x in this Array, searching front to back. */
  function indexOf(x:T, ?fromIndex:Int): Int

  /** Inserts the element x at the position pos. */
  function insert(pos:Int, x:T): Void

  /** Returns an iterator of the Array values. */
  function iterator(): ArrayIterator<T>

  /** Returns a string representation of this Array, with sep separating each element. */
  function join(sep:String): String

  /** Returns an iterator of the Array indices and values. */
  function keyValueIterator(): ArrayKeyValueIterator<T>

  /** Returns position of the last occurrence of x in this Array, searching back to front. */
  function lastIndexOf(x:T, ?fromIndex:Int): Int

  /** Creates a new Array by applying function f to all elements of this. */
  function map<S>(f:T -> S): Array<S>

  /** Removes the last element of this Array and returns it. */
  function pop(): Null<T>

  /** Adds the element x at the end of this Array and returns the new length of this Array. */
  function push(x:T): Int

  /** Removes the first occurrence of x in this Array. */
  function remove(x:T): Bool

  /** Set the length of the Array. */
  function resize(len:Int): Void

  /** Reverse the order of elements of this Array. */
  function reverse(): Void

  /** Removes the first element of this Array and returns it. */
  function shift(): Null<T>

  /** Creates a shallow copy of the range of this Array, starting at and including pos, up to but not including end. */
  function slice(pos:Int, ?end:Int): Array<T>

  /** Sorts this Array according to the comparison function f, where f(x,y) returns 0 if x == y, a positive Int if x > y and a negative Int if x < y. */
  function sort(f:(T, T) -> Int): Void

  /** Removes len elements from this Array, starting at and including pos, an returns them. */
  function splice(pos:Int, len:Int): Array<T>

  /** Returns a string representation of this Array. */
  function toString(): String

  /** Adds the element x at the start of this Array. */
  function unshift(x:T): Void

}
