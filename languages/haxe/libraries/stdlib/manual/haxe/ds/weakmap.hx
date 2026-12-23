import haxe.ds.WeakMap;

/** WeakMap allows mapping of object keys to arbitrary values. */
class WeakMap {

  /** Creates a new WeakMap. */
  function new(): Void

  /** Use `WeakMap.clear():Void` in the `haxe.ds.WeakMap` API. */
  function clear(): Void

  /** Use `WeakMap.copy():WeakMap<K, V>` in the `haxe.ds.WeakMap` API. */
  function copy(): WeakMap<K, V>

  /** Use `WeakMap.exists(key:K):Bool` in the `haxe.ds.WeakMap` API. */
  function exists(key:K): Bool

  /** Use `WeakMap.get(key:K):Null<V>` in the `haxe.ds.WeakMap` API. */
  function get(key:K): Null<V>

  /** Use `WeakMap.iterator():Iterator<V>` in the `haxe.ds.WeakMap` API. */
  function iterator(): Iterator<V>

  /** Use `WeakMap.keyValueIterator():KeyValueIterator<K, V>` in the `haxe.ds.WeakMap` API. */
  function keyValueIterator(): KeyValueIterator<K, V>

  /** Use `WeakMap.keys():Iterator<K>` in the `haxe.ds.WeakMap` API. */
  function keys(): Iterator<K>

  /** Use `WeakMap.remove(key:K):Bool` in the `haxe.ds.WeakMap` API. */
  function remove(key:K): Bool

  /** Use `WeakMap.set(key:K, value:V):Void` in the `haxe.ds.WeakMap` API. */
  function set(key:K, value:V): Void

  /** Use `WeakMap.toString():String` in the `haxe.ds.WeakMap` API. */
  function toString(): String

}
