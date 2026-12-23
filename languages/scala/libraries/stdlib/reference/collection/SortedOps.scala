import scala.collection.SortedOps

/** Members of `scala.collection.SortedOps` from the Scala standard library. */
class SortedOps {

  /** Returns the first key of the collection. */
  def firstKey(): A

  /** Returns the last key of the collection. */
  def lastKey(): A

  /** Creates a ranged projection of this collection. Any mutations in the ranged projection will update this collection and vice versa. */
  def rangeImpl(from: Option[A], until: Option[A]): C

  /** Creates a ranged projection of this collection with both a lower-bound and an upper-bound. */
  def range(from: A, until: A): C

  /** Creates a ranged projection of this collection with no upper-bound. */
  def rangeFrom(from: A): C

  /** Creates a ranged projection of this collection with no lower-bound. */
  def rangeUntil(until: A): C

  /** Creates a range projection of this collection with no lower-bound. @param to The upper-bound (inclusive) of the ranged projection. */
  def rangeTo(to: A): C

}
