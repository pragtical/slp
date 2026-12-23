import haxe.Constraints.IMap;

/** Import `haxe.Constraints.IMap` to access its members. */
class IMap {

  /** Use `IMap.clear():Void` in the `haxe.Constraints.IMap` API. */
  function clear(): Void

  /** Use `IMap.copy():IMap<K, V>` in the `haxe.Constraints.IMap` API. */
  function copy(): IMap<K, V>

  /** Use `IMap.exists(k:K):Bool` in the `haxe.Constraints.IMap` API. */
  function exists(k:K): Bool

  /** Use `IMap.get(k:K):Null<V>` in the `haxe.Constraints.IMap` API. */
  function get(k:K): Null<V>

  /** Use `IMap.iterator():Iterator<V>` in the `haxe.Constraints.IMap` API. */
  function iterator(): Iterator<V>

  /** Use `IMap.keyValueIterator():KeyValueIterator<K, V>` in the `haxe.Constraints.IMap` API. */
  function keyValueIterator(): KeyValueIterator<K, V>

  /** Use `IMap.keys():Iterator<K>` in the `haxe.Constraints.IMap` API. */
  function keys(): Iterator<K>

  /** Use `IMap.remove(k:K):Bool` in the `haxe.Constraints.IMap` API. */
  function remove(k:K): Bool

  /** Use `IMap.set(k:K, v:V):Void` in the `haxe.Constraints.IMap` API. */
  function set(k:K, v:V): Void

  /** Use `IMap.toString():String` in the `haxe.Constraints.IMap` API. */
  function toString(): String

}
