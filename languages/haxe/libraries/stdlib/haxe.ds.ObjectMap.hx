import haxe.ds.ObjectMap;
/** ObjectMap allows mapping of object keys to arbitrary values. */
class ObjectMap {

  /** Creates a new ObjectMap. */
  function new(): Void

  /** See `Map.set` */
  function set(key:K, value:V): Void

  /** See `Map.get` */
  function get(key:K): Null<V>

  /** See `Map.exists` */
  function exists(key:K): Bool

  /** See `Map.remove` */
  function remove(key:K): Bool

  /** See `Map.keys` */
  function keys(): Iterator<K>

  /** See `Map.iterator` */
  function iterator(): Iterator<V>

  /** See `Map.copy` */
  function copy(): ObjectMap<K, V>

  /** See `Map.toString` */
  function toString(): String

  /** See `Map.clear` */
  function clear(): Void
}
