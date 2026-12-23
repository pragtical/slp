import scala.collection.immutable.TreeSeqMap

/** Members of `scala.collection.immutable.TreeSeqMap` from the Scala standard library. */
class TreeSeqMap {

  /** A combined transform and filter function. Returns an `Ordering` such that for each `(key, value)` mapping in this map, if `f(key, value) == None` the map contains no mapping for key, and if `f(key, value) == Some(x)` the map contains `(key, x)`. */
  def modifyOrRemove(f: (Int, T) => Option[S]): Ordering[S]

}
