import haxe.ds.ObjectMap;

/** ObjectMap allows mapping of object keys to arbitrary values. */
class ObjectMap {

  /** Creates a new ObjectMap. */
  function new(): Void

  /** Use `ObjectMap.clear():Void` in the `haxe.ds.ObjectMap` API. */
  function clear(): Void

  /** Available on cs, js, python, macro, neko, java, flash, php, cpp */
  function copy(): ObjectMap<K, V>

  /** Available on lua */
  function copy(): ObjectMap<A, B>

  /** Available on hl */
  function copy(): ObjectMap<K, T>

  /** Available on cs, js, python, hl, macro, neko, java, flash, php, cpp */
  function exists(key:K): Bool

  /** Available on lua */
  function exists(key:A): Bool

  /** Available on cs, js, python, macro, neko, java, flash, php, cpp */
  function get(key:K): Null<V>

  /** Available on lua */
  function get(key:A): Null<B>

  /** Available on hl */
  function get(key:K): Null<T>

  /** Available on cs, js, python, macro, neko, java, flash, php, cpp */
  function iterator(): Iterator<V>

  /** Available on lua */
  function iterator(): Iterator<B>

  /** Available on hl */
  function iterator(): Iterator<T>

  /** Available on cs, js, python, macro, neko, java, flash, php, cpp */
  function keyValueIterator(): KeyValueIterator<K, V>

  /** Available on lua */
  function keyValueIterator(): KeyValueIterator<A, B>

  /** Available on hl */
  function keyValueIterator(): KeyValueIterator<K, T>

  /** Available on cs, js, python, hl, macro, neko, java, flash, php, cpp */
  function keys(): Iterator<K>

  /** Available on lua */
  function keys(): Iterator<A>

  /** Available on cs, js, python, hl, macro, neko, java, flash, php, cpp */
  function remove(key:K): Bool

  /** Available on lua */
  function remove(key:A): Bool

  /** Available on cs, js, python, macro, neko, java, flash, php, cpp */
  function set(key:K, value:V): Void

  /** Available on lua */
  function set(key:A, value:B): Void

  /** Available on hl */
  function set(key:K, value:T): Void

  /** Use `ObjectMap.toString():String` in the `haxe.ds.ObjectMap` API. */
  function toString(): String

}
