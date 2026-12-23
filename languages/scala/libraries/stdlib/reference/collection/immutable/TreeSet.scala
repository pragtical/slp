import scala.collection.immutable.TreeSet

/** Members of `scala.collection.immutable.TreeSet` from the Scala standard library. */
class TreeSet {

  /** Checks if this set contains element `elem`. */
  def contains(elem: A): Boolean

  /** Creates a new `TreeSet` with the entry added. */
  def incl(elem: A): TreeSet[A]

  /** Creates a new `TreeSet` with the entry removed. */
  def excl(elem: A): TreeSet[A]

}
