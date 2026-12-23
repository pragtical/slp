import scala.collection.concurrent.Map

/** Members of `scala.collection.concurrent.Map` from the Scala standard library. */
class Map {

  /** Associates the given key with a given value, unless the key was already associated with some other value. */
  def putIfAbsent(k: K, v: V): Option[V]

  /** Removes the entry for the specified key if it's currently mapped to the specified value. */
  def remove(k: K, v: V): Boolean

  /** Replaces the entry for the given key only if it was previously mapped to a given value. */
  def replace(k: K, oldvalue: V, newvalue: V): Boolean

  /** Replaces the entry for the given key only if it was previously mapped to some value. */
  def replace(k: K, v: V): Option[V]

  /** Updates a mapping for the specified key and its current optionally mapped value (`Some` if there is current mapping, `None` if not). */
  def updateWith(key: K)(remappingFunction: Option[V] => Option[V]): Option[V]

}
