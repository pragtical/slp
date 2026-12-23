import scala.collection.immutable.RedBlackTree

/** Members of `scala.collection.immutable.RedBlackTree` from the Scala standard library. */
class RedBlackTree {

  /** Returns the smallest node with a key larger than or equal to `x`. Returns `null` if there is no such node. */
  def minAfter(tree: Tree[A, B], x: A)(implicit ordering: Ordering[A]): Tree[A, B]

  /** Returns the largest node with a key smaller than `x`. Returns `null` if there is no such node. */
  def maxBefore(tree: Tree[A, B], x: A)(implicit ordering: Ordering[A]): Tree[A, B]

  /** Builds a Tree suitable for a TreeSet from an ordered sequence of keys. */
  def fromOrderedKeys(xs: Iterator[A], size: Int): Tree[A, Null]

  /** Builds a Tree suitable for a TreeMap from an ordered sequence of key/value pairs. */
  def fromOrderedEntries(xs: Iterator[(A, B)], size: Int): Tree[A, B]

}
