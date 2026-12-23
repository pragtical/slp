import scala.collection.immutable.LongMap

/** Members of `scala.collection.immutable.LongMap` from the Scala standard library. */
class LongMap {

  /** What value do we assign to a tip? */
  def valueOf(tip: LongMap.Tip[V]): T

  /** Iterator over key, value pairs of the map in unsigned order of the keys. */
  def iterator(): Iterator[(Long, T)]

  /** Loops over the key, value pairs of the map in unsigned order of the keys. */
  def foreach(f: ((Long, T)) => U): Unit

  /** Loop over the keys of the map. The same as keys.foreach(f), but may be more efficient. */
  def foreachKey(f: Long => U): Unit

  /** Loop over the values of the map. The same as values.foreach(f), but may be more efficient. */
  def foreachValue(f: T => U): Unit

  /** Updates the map, using the provided function to resolve conflicts if the key is already present. */
  def updateWith(key: Long, value: S, f: (T, S) => S): LongMap[S]

  /** A combined transform and filter function. Returns an `LongMap` such that for each `(key, value)` mapping in this map, if `f(key, value) == None` the map contains no mapping for key, and if `f(key, value)`. */
  def modifyOrRemove(f: (Long, T) => Option[S]): LongMap[S]

  /** Forms a union map with that map, using the combining function to resolve conflicts. */
  def unionWith(that: LongMap[S], f: (Long, S, S) => S): LongMap[S]

  /** Forms the intersection of these two maps with a combining function. The resulting map is a map that has only keys present in both maps and has values produced from the original mappings by combining them with `f`. */
  def intersectionWith(that: LongMap[S], f: (Long, T, S) => R): LongMap[R]

  /** Left biased intersection. Returns the map that has all the same mappings as this but only for keys which are present in the other map. */
  def intersection(that: LongMap[R]): LongMap[T]

}
