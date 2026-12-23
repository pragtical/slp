import haxe.ds.List;
/** A linked-list of elements. The list is composed of element container objects that are chained together. It is optimized so that adding or removing an element does not imply copying the whole list content every time. */
class List {

  /** The length of `this` List. */
  var length: Int

  /** Returns the first element of `this` List, or null if no elements exist. */
  function first(): Null<T>

  /** Returns the last element of `this` List, or null if no elements exist. */
  function last(): Null<T>

  /** Returns the first element of `this` List, or null if no elements exist. */
  function pop(): Null<T>

  /** Tells if `this` List is empty. */
  function isEmpty(): Bool

  /** Empties `this` List. */
  function clear(): Void

  /** Removes the first occurrence of `v` in `this` List. */
  function remove(v:T): Bool

  /** Returns an iterator on the elements of the list. */
  function iterator(): ListIterator<T>

  /** Returns an iterator of the List indices and values. */
  function keyValueIterator(): ListKeyValueIterator<T>
}
