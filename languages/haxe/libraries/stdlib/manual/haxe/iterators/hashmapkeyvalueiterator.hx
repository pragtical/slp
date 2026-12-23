import haxe.iterators.HashMapKeyValueIterator;

/** Import `haxe.iterators.HashMapKeyValueIterator` to access its members. */
class HashMapKeyValueIterator {

  /** Use `HashMapKeyValueIterator.new(map:HashMap<K, V>)` in the `haxe.iterators.HashMapKeyValueIterator` API. */
  function new(map:HashMap<K, V>): Void

  /** Use `HashMapKeyValueIterator.hasNext():Bool` in the `haxe.iterators.HashMapKeyValueIterator` API. */
  function hasNext(): Bool

  /** Use `HashMapKeyValueIterator.next():{value:V, key:K}` in the `haxe.iterators.HashMapKeyValueIterator` API. */
  function next(): {value:V, key:K}

}
