import haxe.ds.BalancedTree;
/** BalancedTree allows key-value mapping with arbitrary keys, as long as they can be ordered. By default, `Reflect.compare` is used in the `compare` method, which can be overridden in subclasses. */
class BalancedTree {

  /** Returns the value `key` is bound to. */
  function get(key:K): Null<V>

  /** Iterates over the bound values of `this` BalancedTree. */
  function iterator(): Iterator<V>

  /** See `Map.keyValueIterator` */
  function keyValueIterator(): KeyValueIterator<K, V>

  /** Iterates over the keys of `this` BalancedTree. */
  function keys(): Iterator<K>

  /** Removes all keys from `this` BalancedTree. */
  function clear(): Void
}
