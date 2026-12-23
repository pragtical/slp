import scala.collection.mutable.RedBlackTree

/** Members of `scala.collection.mutable.RedBlackTree` from the Scala standard library. */
class RedBlackTree {

  /** Returns the first (lowest) map entry with a key equal or greater than `key`. Returns `None` if there is no such node. */
  def minAfter(tree: Tree[A, B], key: A)(implicit ord: Ordering[A]): Option[(A, B)]

  /** Returns the last (highest) map entry with a key smaller than `key`. Returns `None` if there is no such node. */
  def maxBefore(tree: Tree[A, B], key: A)(implicit ord: Ordering[A]): Option[(A, B)]

  /** Checks if the tree is in a valid state. That happens if: - It is a valid binary search tree; - All red-black properties are satisfied; - All non-null nodes have their `parent` reference correct; - The size variable in `tree` corresponds to the actual size of the tree. */
  def isValid(tree: Tree[A, B]): Boolean

  /** Builds a Tree suitable for a TreeSet from an ordered sequence of keys */
  def fromOrderedKeys(xs: Iterator[A], size: Int): Tree[A, Null]

  /** Builds a Tree suitable for a TreeMap from an ordered sequence of key/value pairs */
  def fromOrderedEntries(xs: Iterator[(A, B)], size: Int): Tree[A, B]

}
