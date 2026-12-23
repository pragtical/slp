import scala.collection.immutable.Range

/** Members of `scala.collection.immutable.Range` from the Scala standard library. */
class Range {

  /** The last element of this range. This method will return the correct value even if there are too many elements to iterate over. */
  def last(): Int

  /** Creates a new range containing all the elements of this range except the last one. */
  def init(): Range

  /** Creates a new range containing all the elements of this range except the first one. */
  def tail(): Range

  /** Create a new range with the `start` and `end` values of this range and a new `step`. */
  def by(step: Int): Range

  /** Creates a new range containing the first `n` elements of this range. */
  def take(n: Int): Range

  /** Creates a new range containing all the elements of this range except the first `n` elements. */
  def drop(n: Int): Range

  /** Creates a new range consisting of the last `n` elements of the range. */
  def takeRight(n: Int): Range

  /** Creates a new range consisting of the initial `length - n` elements of the range. */
  def dropRight(n: Int): Range

  /** Creates a new range containing the elements starting at `from` up to but not including `until`. */
  def slice(from: Int, until: Int): Range

  /** Returns the reverse of this range. */
  def reverse(): Range

  /** Make range inclusive. */
  def inclusive(): Range

  /** Counts the number of range elements. precondition: step != 0 If the size of the range exceeds Int.MaxValue, the result will be negative. */
  def count(start: Int, end: Int, step: Int, isInclusive: Boolean): Int

  /** Make a range from `start` until `end` (exclusive) with given step value. */
  def apply(start: Int, end: Int, step: Int): Range.Exclusive

  /** Make a range from `start` until `end` (exclusive) with step value 1. */
  def apply(start: Int, end: Int): Range.Exclusive

  /** Make an inclusive range from `start` to `end` with given step value. */
  def inclusive(start: Int, end: Int, step: Int): Range.Inclusive

  /** Make an inclusive range from `start` to `end` with step value 1. */
  def inclusive(start: Int, end: Int): Range.Inclusive

}
