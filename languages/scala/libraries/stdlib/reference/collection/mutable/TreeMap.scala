import scala.collection.mutable.TreeMap

/** Members of `scala.collection.mutable.TreeMap` from the Scala standard library. */
class TreeMap {

  /** Creates a ranged projection of this map. Any mutations in the ranged projection will update the original map and vice versa. */
  def rangeImpl(from: Option[K], until: Option[K]): TreeMap[K, V]

}
