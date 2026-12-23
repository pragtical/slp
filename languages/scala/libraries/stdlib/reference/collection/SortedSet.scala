import scala.collection.SortedSet

/** Members of `scala.collection.SortedSet` from the Scala standard library. */
class SortedSet {

  /** The companion object of this sorted set, providing various factory methods. */
  def sortedIterableFactory(): SortedIterableFactory[CC]

  /** Widens the type of this set to its unsorted counterpart. */
  def unsorted(): Set[A]

  /** Creates an iterator that contains all values from this collection greater than or equal to `start` according to the ordering of this collection. x.iteratorFrom(y) is equivalent to but will usually be more efficient than x.from(y).iterator. */
  def iteratorFrom(start: A): Iterator[A]

  /** Finds the smallest element larger than or equal to a given key. */
  def minAfter(key: A): Option[A]

  /** Finds the largest element less than a given key. */
  def maxBefore(key: A): Option[A]

  /** Builds a new sorted collection by applying a function to all elements of this SortedSet. */
  def map(f: A => B)(implicit @implicitNotFound(SortedSetOps.ordMsg) ev: Ordering[B]): CC[B]

  /** Builds a new sorted collection by applying a function to all elements of this SortedSet and using the elements of the resulting collections. */
  def flatMap(f: A => IterableOnce[B])(implicit @implicitNotFound(SortedSetOps.ordMsg) ev: Ordering[B]): CC[B]

  /** Returns a SortedSet formed from this SortedSet and another iterable collection by combining corresponding elements in pairs. If one of the two collections is longer than the other, its remaining elements are ignored. */
  def zip(that: IterableOnce[B])(implicit @implicitNotFound(SortedSetOps.zipOrdMsg) ev: Ordering[(A @uncheckedVariance, B)]): CC[(A @uncheckedVariance, B)]

  /** Builds a new sorted collection by applying a partial function to all elements of this SortedSet on which the function is defined. */
  def collect(pf: scala.PartialFunction[A, B])(implicit @implicitNotFound(SortedSetOps.ordMsg) ev: Ordering[B]): CC[B]

}
