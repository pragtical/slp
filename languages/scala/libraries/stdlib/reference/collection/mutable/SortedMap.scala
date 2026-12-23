import scala.collection.mutable.SortedMap

/** Members of `scala.collection.mutable.SortedMap` from the Scala standard library. */
class SortedMap {

  /** The same sorted map with a given default function. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefault`. */
  def withDefault(d: K => V): SortedMap[K, V]

  /** The same map with a given default value. Note: The default is only used for `apply`. Other methods like `get`, `contains`, `iterator`, `keys`, etc. are not affected by `withDefaultValue`. */
  def withDefaultValue(d: V): SortedMap[K, V]

}
