import scala.collection.immutable.IntMap

/** Members of `scala.collection.immutable.IntMap` from the Scala standard library. */
class IntMap {

  /** What value do we assign to a tip? */
  def valueOf(tip: IntMap.Tip[V]): T

  /** Iterator over key, value pairs of the map in unsigned order of the keys. */
  def iterator(): Iterator[(Int, T)]

  /** Loops over the key, value pairs of the map in unsigned order of the keys. */
  def foreach(f: ((Int, T)) => U): Unit

  /** Loop over the keys of the map. The same as `keys.foreach(f)`, but may be more efficient. */
  def foreachKey(f: Int => U): Unit

  /** Loop over the values of the map. The same as `values.foreach(f)`, but may be more efficient. */
  def foreachValue(f: T => U): Unit

  /** Updates the map, using the provided function to resolve conflicts if the key is already present. */
  def updateWith(key: Int, value: S, f: (T, S) => S): IntMap[S]

  /** A combined transform and filter function. Returns an `IntMap` such that for each `(key, value)` mapping in this map, if `f(key, value) == None` the map contains no mapping for key, and if `f(key, value)`. */
  def modifyOrRemove(f: (Int, T) => Option[S]): IntMap[S]

  /** Forms a union map with that map, using the combining function to resolve conflicts. */
  def unionWith(that: IntMap[S], f: (Int, S, S) => S): IntMap[S]

  /** Forms the intersection of these two maps with a combining function. The resulting map is a map that has only keys present in both maps and has values produced from the original mappings by combining them with `f`. */
  def intersectionWith(that: IntMap[S], f: (Int, T, S) => R): IntMap[R]

  /** Left biased intersection. Returns the map that has all the same mappings as this but only for keys which are present in the other map. */
  def intersection(that: IntMap[R]): IntMap[T]

}
