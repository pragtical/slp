import haxe.iterators.MapKeyValueIterator;

/** This Key/Value iterator can be used to iterate across maps. */
class MapKeyValueIterator {

  /** Use `MapKeyValueIterator.new(map:IMap<K, V>)` in the `haxe.iterators.MapKeyValueIterator` API. */
  function new(map:IMap<K, V>): Void

  /** Use `MapKeyValueIterator.hasNext():Bool` in the `haxe.iterators.MapKeyValueIterator` API. */
  function hasNext(): Bool

  /** Use `MapKeyValueIterator.next():{value:V, key:K}` in the `haxe.iterators.MapKeyValueIterator` API. */
  function next(): {value:V, key:K}

}
