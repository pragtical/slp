import scala.collection.Set

/** Members of `scala.collection.Set` from the Scala standard library. */
class Set {

  /** Equality of sets is implemented using the lookup method `contains`. This method returns `true` if - the argument `that` is a `Set`, - the two sets have the same `size`, and - for every `element` this set, `other.contains(element) == true`. */
  def equals(that: Any): Boolean

  /** Tests if some element is contained in this set. */
  def apply(elem: A): Boolean

  /** Tests whether this set is a subset of another set. */
  def subsetOf(that: Set[A]): Boolean

  /** An iterator over all subsets of this set of the given size. If the requested size is impossible, an empty iterator is returned. */
  def subsets(len: Int): Iterator[C]

  /** An iterator over all subsets of this set. */
  def subsets(): Iterator[C]

  /** Computes the intersection between this set and another set. */
  def intersect(that: Set[A]): C

  /** Computes the difference of this set and another set. */
  def diff(that: Set[A]): C

  /** Creates a new `ccoll` by adding all elements contained in another collection to this Set, omitting duplicates. */
  def concat(that: collection.IterableOnce[A]): C

  /** Computes the union between of set and another set. */
  def union(that: Set[A]): C

}
