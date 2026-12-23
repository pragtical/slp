import haxe.ds.List;

/** A linked-list of elements. The list is composed of element container objects that are chained together. It is optimized so that adding or removing an element does not imply copying the whole list content every time. */
class List {

  /** Creates a new empty list. */
  function new(): Void

  /** The length of this List. */
  var length: Int

  /** Adds element item at the end of this List. */
  function add(item:T): Void

  /** Empties this List. */
  function clear(): Void

  /** Returns a list filtered with f. The returned list will contain all elements for which f(x) == true. */
  function filter(f:T -> Bool): List<T>

  /** Returns the first element of this List, or null if no elements exist. */
  function first(): Null<T>

  /** Tells if this List is empty. */
  function isEmpty(): Bool

  /** Returns an iterator on the elements of the list. */
  function iterator(): ListIterator<T>

  /** Returns a string representation of this List, with sep separating each element. */
  function join(sep:String): String

  /** Returns an iterator of the List indices and values. */
  function keyValueIterator(): ListKeyValueIterator<T>

  /** Returns the last element of this List, or null if no elements exist. */
  function last(): Null<T>

  /** Returns a new list where all elements have been converted by the function f. */
  function map<X>(f:T -> X): List<X>

  /** Returns the first element of this List, or null if no elements exist. */
  function pop(): Null<T>

  /** Adds element item at the beginning of this List. */
  function push(item:T): Void

  /** Removes the first occurrence of v in this List. */
  function remove(v:T): Bool

  /** Returns a string representation of this List. */
  function toString(): String

}
