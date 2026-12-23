import haxe.ds.IntMap;
/** IntMap allows mapping of Int keys to arbitrary values. */
class IntMap {

  /** Creates a new IntMap. */
  function new(): Void

  /** See `Map.set` */
  function set(key:Int, value:T): Void

  /** See `Map.get` */
  function get(key:Int): Null<T>

  /** See `Map.exists` */
  function exists(key:Int): Bool

  /** See `Map.remove` */
  function remove(key:Int): Bool

  /** See `Map.keys` */
  function keys(): Iterator<Int>

  /** See `Map.iterator` */
  function iterator(): Iterator<T>

  /** See `Map.copy` */
  function copy(): IntMap<T>

  /** See `Map.toString` */
  function toString(): String

  /** See `Map.clear` */
  function clear(): Void
}
