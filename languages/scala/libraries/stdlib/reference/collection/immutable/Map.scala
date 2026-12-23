import scala.collection.immutable.Map

/** Members of `scala.collection.immutable.Map` from the Scala standard library. */
class Map {

  /** The same map with a given default function. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefault`. */
  def withDefault(d: K => V1): Map[K, V1]

  /** The same map with a given default value. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefaultValue`. */
  def withDefaultValue(d: V1): Map[K, V1]

  /** Removes a key from this map, returning a new map. */
  def removed(key: K): C

  /** Creates a new Map from this Map by removing all elements of another collection. */
  def removedAll(keys: IterableOnce[K]): C

  /** Creates a new map obtained by updating this map with a given key/value pair. @param key the key @param value the value @tparam V1 the type of the added value @return A new map with the new key/value mapping added to this map. */
  def updated(key: K, value: V1): CC[K, V1]

  /** Updates a mapping for the specified key and its current optionally mapped value (`Some` if there is current mapping, `None` if not). */
  def updatedWith(key: K)(remappingFunction: Option[V] => Option[V1]): CC[K,V1]

  /** This function transforms all the values of mappings contained in this map with function `f`. */
  def transform(f: (K, V) => W): CC[K, W]

}
