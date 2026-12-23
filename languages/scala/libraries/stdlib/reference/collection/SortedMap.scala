import scala.collection.SortedMap

/** Members of `scala.collection.SortedMap` from the Scala standard library. */
class SortedMap {

  /** The companion object of this sorted map, providing various factory methods. */
  def sortedMapFactory(): SortedMapFactory[CC]

  /** Creates an iterator over all the key/value pairs contained in this map having a key greater than or equal to `start` according to the ordering of this map. x.iteratorFrom(y) is equivalent to but often more efficient than x.from(y).iterator. */
  def iteratorFrom(start: K): Iterator[(K, V)]

  /** Creates an iterator over all the keys(or elements) contained in this collection greater than or equal to `start` according to the ordering of this collection. x.keysIteratorFrom(y) is equivalent to but often more efficient than x.from(y).keysIterator. */
  def keysIteratorFrom(start: K): Iterator[K]

  /** Creates an iterator over all the values contained in this map that are associated with a key greater than or equal to `start` according to the ordering of this map. x.valuesIteratorFrom(y) is equivalent to but often more efficient than x.from(y).valuesIterator. */
  def valuesIteratorFrom(start: K): Iterator[V]

  /** Finds the element with smallest key larger than or equal to a given key. */
  def minAfter(key: K): Option[(K, V)]

  /** Finds the element with largest key less than a given key. */
  def maxBefore(key: K): Option[(K, V)]

  /** Builds a new sorted map by applying a function to all elements of this SortedMap. */
  def map(f: ((K, V)) => (K2, V2))(implicit @implicitNotFound(SortedMapOps.ordMsg) ordering: Ordering[K2]): CC[K2, V2]

  /** Builds a new sorted map by applying a function to all elements of this SortedMap and using the elements of the resulting collections. */
  def flatMap(f: ((K, V)) => IterableOnce[(K2, V2)])(implicit @implicitNotFound(SortedMapOps.ordMsg) ordering: Ordering[K2]): CC[K2, V2]

  /** Builds a new sorted map by applying a partial function to all elements of this SortedMap on which the function is defined. */
  def collect(pf: PartialFunction[(K, V), (K2, V2)])(implicit @implicitNotFound(SortedMapOps.ordMsg) ordering: Ordering[K2]): CC[K2, V2]

}
