import scala.collection.mutable.ArrayDeque

/** Members of `scala.collection.mutable.ArrayDeque` from the Scala standard library. */
class ArrayDeque {

  /** Use `ArrayDeque.removeHeadOption(resizeInternalRepr: Boolean = false)` from `scala.collection.mutable.ArrayDeque`. */
  def removeHeadOption(resizeInternalRepr: Boolean = false): Option[A]

  /** Unsafely remove the first element (throws exception when empty) See also removeHeadOption(). */
  def removeHead(resizeInternalRepr: Boolean = false): A

  /** Use `ArrayDeque.removeLastOption(resizeInternalRepr: Boolean = false)` from `scala.collection.mutable.ArrayDeque`. */
  def removeLastOption(resizeInternalRepr: Boolean = false): Option[A]

  /** Unsafely remove the last element (throws exception when empty) See also removeLastOption(). */
  def removeLast(resizeInternalRepr: Boolean = false): A

  /** Remove all elements from this collection and return the elements while emptying this data structure. */
  def removeAll(): scala.collection.immutable.Seq[A]

  /** Remove all elements from this collection and return the elements in reverse while emptying this data structure. */
  def removeAllReverse(): scala.collection.immutable.Seq[A]

  /** Returns and removes all elements from the left of this queue which satisfy the given predicate. */
  def removeHeadWhile(f: A => Boolean): scala.collection.immutable.Seq[A]

  /** Returns and removes all elements from the right of this queue which satisfy the given predicate. */
  def removeLastWhile(f: A => Boolean): scala.collection.immutable.Seq[A]

  /** Returns the first element which satisfies the given predicate after or at some start index and removes this element from the collections */
  def removeFirst(p: A => Boolean, from: Int = 0): Option[A]

  /** Returns all elements in this collection which satisfy the given predicate and removes those elements from this collections. */
  def removeAll(p: A => Boolean): scala.collection.immutable.Seq[A]

  /** Note: This does not actually resize the internal representation. See clearAndShrink if you want to also resize internally. */
  def clear(): Unit

  /** Clears this buffer and shrinks to @param size. */
  def clearAndShrink(size: Int = ArrayDeque.DefaultInitialSize): this.type

  /** Trims the capacity of this ArrayDeque's instance to be the current size. */
  def trimToSize(): Unit

  /** This is a more general version of copyToArray - this also accepts a srcStart unlike copyToArray This copies maxItems elements from this collections srcStart to dest's destStart If we reach the end of either collections before we could copy maxItems, we simply stop copying. */
  def copySliceToArray(srcStart: Int, dest: Array[_], destStart: Int, maxItems: Int): dest.type

}
