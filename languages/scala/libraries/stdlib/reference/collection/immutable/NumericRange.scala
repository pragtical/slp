import scala.collection.immutable.NumericRange

/** Members of `scala.collection.immutable.NumericRange` from the Scala standard library. */
class NumericRange {

  /** Create a new range with the start and end values of this range and a new `step`. */
  def by(newStep: T): NumericRange[T]

  /** Create a copy of this range. */
  def copy(start: T, end: T, step: T): NumericRange[T]

  /** Calculates the number of elements in a range given start, end, step, and whether or not it is inclusive. Throws an exception if step == 0 or the number of elements exceeds the maximum Int. */
  def count(start: T, end: T, step: T, isInclusive: Boolean)(implicit num: Integral[T]): Int

}
