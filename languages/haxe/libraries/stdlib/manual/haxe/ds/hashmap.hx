import haxe.ds.HashMap;

/** HashMap allows mapping of hashable objects to arbitrary values. */
class HashMap {

  /** Use `HashMap.clear(this:HashMapData<K, V>):Void` in the `haxe.ds.HashMap` API. */
  static function clear(this:HashMapData<K, V>): Void

  /** Use `HashMap.copy(this:HashMapData<K, V>):HashMap<K, V>` in the `haxe.ds.HashMap` API. */
  static function copy(this:HashMapData<K, V>): HashMap<K, V>

  /** Use `HashMap.exists(this:HashMapData<K, V>, k:K):Bool` in the `haxe.ds.HashMap` API. */
  static function exists(this:HashMapData<K, V>, k:K): Bool

  /** Use `HashMap.get(this:HashMapData<K, V>, k:K):Null<V>` in the `haxe.ds.HashMap` API. */
  static function get(this:HashMapData<K, V>, k:K): Null<V>

  /** Use `HashMap.iterator(this:HashMapData<K, V>):Iterator<V>` in the `haxe.ds.HashMap` API. */
  static function iterator(this:HashMapData<K, V>): Iterator<V>

  /** Use `HashMap.keyValueIterator(this:HashMapData<K, V>):HashMapKeyValueIterator<K, V>` in the `haxe.ds.HashMap` API. */
  static function keyValueIterator(this:HashMapData<K, V>): HashMapKeyValueIterator<K, V>

  /** Use `HashMap.keys(this:HashMapData<K, V>):Iterator<K>` in the `haxe.ds.HashMap` API. */
  static function keys(this:HashMapData<K, V>): Iterator<K>

  /** Use `HashMap.remove(this:HashMapData<K, V>, k:K):Bool` in the `haxe.ds.HashMap` API. */
  static function remove(this:HashMapData<K, V>, k:K): Bool

  /** Use `HashMap.set(this:HashMapData<K, V>, k:K, v:V):Void` in the `haxe.ds.HashMap` API. */
  static function set(this:HashMapData<K, V>, k:K, v:V): Void

}
