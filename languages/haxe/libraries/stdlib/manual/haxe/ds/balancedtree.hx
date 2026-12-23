import haxe.ds.BalancedTree;

/** BalancedTree allows key-value mapping with arbitrary keys, as long as they can be ordered. By default, Reflect.compare is used in the compare method, which can be overridden in subclasses. */
class BalancedTree {

  /** Creates a new BalancedTree, which is initially empty. */
  function new(): Void

  /** Removes all keys from this BalancedTree. */
  function clear(): Void

  /** Use `BalancedTree.copy():BalancedTree<K, V>` in the `haxe.ds.BalancedTree` API. */
  function copy(): BalancedTree<K, V>

  /** Tells if key is bound to a value. */
  function exists(key:K): Bool

  /** Returns the value key is bound to. */
  function get(key:K): Null<V>

  /** Iterates over the bound values of this BalancedTree. */
  function iterator(): Iterator<V>

  /** Use `BalancedTree.keyValueIterator():KeyValueIterator<K, V>` in the `haxe.ds.BalancedTree` API. */
  function keyValueIterator(): KeyValueIterator<K, V>

  /** Iterates over the keys of this BalancedTree. */
  function keys(): Iterator<K>

  /** Removes the current binding of key. */
  function remove(key:K): Bool

  /** Binds key to value. */
  function set(key:K, value:V): Void

  /** Use `BalancedTree.toString():String` in the `haxe.ds.BalancedTree` API. */
  function toString(): String

}
