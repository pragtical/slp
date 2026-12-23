import haxe.iterators.DynamicAccessKeyValueIterator;

/** This Key/Value iterator can be used to iterate over haxe.DynamicAccess. */
class DynamicAccessKeyValueIterator {

  /** Use `DynamicAccessKeyValueIterator.new(access:DynamicAccess<T>)` in the `haxe.iterators.DynamicAccessKeyValueIterator` API. */
  function new(access:DynamicAccess<T>): Void

  /** Use `DynamicAccessKeyValueIterator.hasNext():Bool` in the `haxe.iterators.DynamicAccessKeyValueIterator` API. */
  function hasNext(): Bool

  /** Use `DynamicAccessKeyValueIterator.next():{value:T, key:String}` in the `haxe.iterators.DynamicAccessKeyValueIterator` API. */
  function next(): {value:T, key:String}

}
