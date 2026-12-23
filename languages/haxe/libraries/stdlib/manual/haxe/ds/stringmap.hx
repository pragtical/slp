import haxe.ds.StringMap;

/** StringMap allows mapping of String keys to arbitrary values. */
class StringMap {

  /** Creates a new StringMap. */
  function new(): Void

  /** Use `StringMap.clear():Void` in the `haxe.ds.StringMap` API. */
  function clear(): Void

  /** Use `StringMap.copy():StringMap<T>` in the `haxe.ds.StringMap` API. */
  function copy(): StringMap<T>

  /** Use `StringMap.exists(key:String):Bool` in the `haxe.ds.StringMap` API. */
  function exists(key:String): Bool

  /** Use `StringMap.get(key:String):Null<T>` in the `haxe.ds.StringMap` API. */
  function get(key:String): Null<T>

  /** (cs, java) Implementation detail: Do not set() any new value while iterating, as it may cause a resize, which will break iteration. */
  function iterator(): Iterator<T>

  /** Use `StringMap.keyValueIterator():KeyValueIterator<String, T>` in the `haxe.ds.StringMap` API. */
  function keyValueIterator(): KeyValueIterator<String, T>

  /** (cs, java) Implementation detail: Do not set() any new value while iterating, as it may cause a resize, which will break iteration. */
  function keys(): Iterator<String>

  /** Use `StringMap.remove(key:String):Bool` in the `haxe.ds.StringMap` API. */
  function remove(key:String): Bool

  /** Use `StringMap.set(key:String, value:T):Void` in the `haxe.ds.StringMap` API. */
  function set(key:String, value:T): Void

  /** Use `StringMap.toString():String` in the `haxe.ds.StringMap` API. */
  function toString(): String

}
