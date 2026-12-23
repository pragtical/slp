import haxe.ds.IntMap;

/** IntMap allows mapping of Int keys to arbitrary values. */
class IntMap {

  /** Creates a new IntMap. */
  function new(): Void

  /** Use `IntMap.clear():Void` in the `haxe.ds.IntMap` API. */
  function clear(): Void

  /** Use `IntMap.copy():IntMap<T>` in the `haxe.ds.IntMap` API. */
  function copy(): IntMap<T>

  /** Use `IntMap.exists(key:Int):Bool` in the `haxe.ds.IntMap` API. */
  function exists(key:Int): Bool

  /** Use `IntMap.get(key:Int):Null<T>` in the `haxe.ds.IntMap` API. */
  function get(key:Int): Null<T>

  /** (cs, java) Implementation detail: Do not set() any new value while iterating, as it may cause a resize, which will break iteration. */
  function iterator(): Iterator<T>

  /** Use `IntMap.keyValueIterator():KeyValueIterator<Int, T>` in the `haxe.ds.IntMap` API. */
  function keyValueIterator(): KeyValueIterator<Int, T>

  /** (cs, java) Implementation detail: Do not set() any new value while iterating, as it may cause a resize, which will break iteration. */
  function keys(): Iterator<Int>

  /** Use `IntMap.remove(key:Int):Bool` in the `haxe.ds.IntMap` API. */
  function remove(key:Int): Bool

  /** Use `IntMap.set(key:Int, value:T):Void` in the `haxe.ds.IntMap` API. */
  function set(key:Int, value:T): Void

  /** Use `IntMap.toString():String` in the `haxe.ds.IntMap` API. */
  function toString(): String

}
