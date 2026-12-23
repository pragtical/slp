import haxe.ds.UnsafeStringMap;

/** This is similar to StringMap excepts that it does not sanitize the keys. As a result, it will be faster to access the map for reading, but it might fail with some reserved keys such as constructor or prototype. */
class UnsafeStringMap {

  /** Use `UnsafeStringMap.new()` in the `haxe.ds.UnsafeStringMap` API. */
  function new(): Void

  /** Use `UnsafeStringMap.clear():Void` in the `haxe.ds.UnsafeStringMap` API. */
  function clear(): Void

  /** Use `UnsafeStringMap.copy():UnsafeStringMap<T>` in the `haxe.ds.UnsafeStringMap` API. */
  function copy(): UnsafeStringMap<T>

  /** Use `UnsafeStringMap.exists(key:String):Bool` in the `haxe.ds.UnsafeStringMap` API. */
  function exists(key:String): Bool

  /** Use `UnsafeStringMap.get(key:String):Null<T>` in the `haxe.ds.UnsafeStringMap` API. */
  function get(key:String): Null<T>

  /** Use `UnsafeStringMap.iterator():Iterator<T>` in the `haxe.ds.UnsafeStringMap` API. */
  function iterator(): Iterator<T>

  /** Use `UnsafeStringMap.keyValueIterator():KeyValueIterator<String, T>` in the `haxe.ds.UnsafeStringMap` API. */
  function keyValueIterator(): KeyValueIterator<String, T>

  /** Use `UnsafeStringMap.keys():Iterator<String>` in the `haxe.ds.UnsafeStringMap` API. */
  function keys(): Iterator<String>

  /** Use `UnsafeStringMap.remove(key:String):Bool` in the `haxe.ds.UnsafeStringMap` API. */
  function remove(key:String): Bool

  /** Use `UnsafeStringMap.set(key:String, value:T):Void` in the `haxe.ds.UnsafeStringMap` API. */
  function set(key:String, value:T): Void

  /** Use `UnsafeStringMap.toString():String` in the `haxe.ds.UnsafeStringMap` API. */
  function toString(): String

}
