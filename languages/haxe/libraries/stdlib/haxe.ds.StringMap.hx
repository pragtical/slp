import haxe.ds.StringMap;
/** StringMap allows mapping of String keys to arbitrary values. */
class StringMap {

  /** Creates a new StringMap. */
  function new(): Void

  /** See `Map.set` */
  function set(key:String, value:T): Void

  /** See `Map.get` */
  function get(key:String): Null<T>

  /** See `Map.exists` */
  function exists(key:String): Bool

  /** See `Map.remove` */
  function remove(key:String): Bool

  /** See `Map.keys` */
  function keys(): Iterator<String>

  /** See `Map.iterator` */
  function iterator(): Iterator<T>

  /** See `Map.copy` */
  function copy(): StringMap<T>

  /** See `Map.toString` */
  function toString(): String

  /** See `Map.clear` */
  function clear(): Void
}
