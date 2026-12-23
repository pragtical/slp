import haxe.ds.Map;

/** Map allows key to value mapping for arbitrary value types, and many key types. */
class Map {

  /** Removes all keys from this Map. */
  static function clear(this:IMap<K, V>): Void

  /** Returns a shallow copy of this map. */
  static function copy(this:IMap<K, V>): Map<K, V>

  /** Returns true if key has a mapping, false otherwise. */
  static function exists(this:IMap<K, V>, key:K): Bool

  /** Returns the current mapping of key. */
  static function get(this:IMap<K, V>, key:K): Null<V>

  /** Returns an Iterator over the values of this Map. */
  static function iterator(this:IMap<K, V>): Iterator<V>

  /** Returns an Iterator over the keys and values of this Map. */
  static function keyValueIterator(this:IMap<K, V>): KeyValueIterator<K, V>

  /** Returns an Iterator over the keys of this Map. */
  static function keys(this:IMap<K, V>): Iterator<K>

  /** Removes the mapping of key and returns true if such a mapping existed, false otherwise. */
  static function remove(this:IMap<K, V>, key:K): Bool

  /** Maps key to value. */
  static function set(this:IMap<K, V>, key:K, value:V): Void

  /** Returns a String representation of this Map. */
  static function toString(this:IMap<K, V>): String

}
