import scala.collection.immutable.SortedMap

/** Members of `scala.collection.immutable.SortedMap` from the Scala standard library. */
class SortedMap {

  /** The same map with a given default function. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefault`. */
  def withDefault(d: K => V1): SortedMap[K, V1]

  /** The same map with a given default value. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefaultValue`. */
  def withDefaultValue(d: V1): SortedMap[K, V1]

}
