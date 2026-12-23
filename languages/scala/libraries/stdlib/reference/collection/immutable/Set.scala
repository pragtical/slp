import scala.collection.immutable.Set

/** Members of `scala.collection.immutable.Set` from the Scala standard library. */
class Set {

  /** Creates a new set with an additional element, unless the element is already present. */
  def incl(elem: A): C

  /** Creates a new set with a given element removed from this set. */
  def excl(elem: A): C

  /** Creates a new Set from this Set by removing all elements of another collection. */
  def removedAll(that: IterableOnce[A]): C

}
