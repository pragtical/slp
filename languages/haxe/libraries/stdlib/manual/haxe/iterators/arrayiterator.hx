import haxe.iterators.ArrayIterator;

/** This iterator is used only when Array<T> is passed to Iterable<T> */
class ArrayIterator {

  /** Create a new ArrayIterator. */
  function new(array:Array<T>): Void

  /** Use `ArrayIterator.hasNext():Bool` in the `haxe.iterators.ArrayIterator` API. */
  function hasNext(): Bool

  /** Use `ArrayIterator.next():T` in the `haxe.iterators.ArrayIterator` API. */
  function next(): T

}
