import scala.collection.mutable.Map

/** Members of `scala.collection.mutable.Map` from the Scala standard library. */
class Map {

  /** The same map with a given default function. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefaultValue`. */
  def withDefault(d: K => V): Map[K, V]

  /** The same map with a given default value. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefaultValue`. */
  def withDefaultValue(d: V): Map[K, V]

  /** Adds a new key/value pair to this map and optionally returns previously bound value. If the map already contains a mapping for the key, it will be overridden by the new value. */
  def put(key: K, value: V): Option[V]

  /** Adds a new key/value pair to this map. If the map already contains a mapping for the key, it will be overridden by the new value. */
  def update(key: K, value: V): Unit

  /** Update a mapping for the specified key and its current optionally mapped value (`Some` if there is current mapping, `None` if not). */
  def updateWith(key: K)(remappingFunction: Option[V] => Option[V]): Option[V]

  /** If given key is already in this map, returns associated value. */
  def getOrElseUpdate(key: K, @deprecatedName("op", since="2.13.13") defaultValue: => V): V

  /** Removes a key from this map, returning the value associated previously with that key as an option. @param key the key to be removed @return an option value containing the value associated previously with `key`, or `None` if `key` was not defined in the map before. */
  def remove(key: K): Option[V]

  /** Retains only those mappings for which the predicate `p` returns `true`. */
  def filterInPlace(p: (K, V) => Boolean): this.type

  /** Applies a transformation function to all values contained in this map. The transformation function produces new values from existing keys associated values. */
  def mapValuesInPlace(f: (K, V) => V): this.type

}
