import haxe.iterators.DynamicAccessIterator;

/** This iterator can be used to iterate over the values of haxe.DynamicAccess. */
class DynamicAccessIterator {

  /** Use `DynamicAccessIterator.new(access:DynamicAccess<T>)` in the `haxe.iterators.DynamicAccessIterator` API. */
  function new(access:DynamicAccess<T>): Void

  /** Use `DynamicAccessIterator.hasNext():Bool` in the `haxe.iterators.DynamicAccessIterator` API. */
  function hasNext(): Bool

  /** Use `DynamicAccessIterator.next():T` in the `haxe.iterators.DynamicAccessIterator` API. */
  function next(): T

}
