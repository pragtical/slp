import haxe.ds.Int64Map;
/** Int64Map allows mapping of Int64 keys to arbitrary values. */
class Int64Map {

  /** Creates a new Int64Map. */
  function new(): Void

  /** See `Map.set` */
  function set(key:Int64, value:T): Void

  /** See `Map.get` */
  function get(key:Int64): Null<T>

  /** See `Map.exists` */
  function exists(key:Int64): Bool

  /** See `Map.remove` */
  function remove(key:Int64): Bool

  /** See `Map.keys` */
  function keys(): Iterator<Int64>

  /** See `Map.iterator` */
  function iterator(): Iterator<T>

  /** See `Map.keyValueIterator` */
  function keyValueIterator(): KeyValueIterator<Int64, T>

  /** See `Map.copy` */
  function copy(): Int64Map<T>

  /** See `Map.toString` */
  function toString(): String

  /** See `Map.clear` */
  function clear(): Void
}
