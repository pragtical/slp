import scala.collection.mutable.Set

/** Members of `scala.collection.mutable.Set` from the Scala standard library. */
class Set {

  /** Checks whether the set contains the given element, and adds it if not. */
  def add(elem: A): Boolean

  /** Updates the presence of a single element in this set. */
  def update(elem: A, included: Boolean): Unit

  /** Removes an element from this set. */
  def remove(elem: A): Boolean

  /** Removes all elements from the set for which do not satisfy a predicate. @param p the predicate used to test elements. Only elements for which `p` returns `true` are retained in the set; all others are removed. */
  def filterInPlace(p: A => Boolean): this.type

}
