import scala.collection.mutable.ArrayBuffer

/** Members of `scala.collection.mutable.ArrayBuffer` from the Scala standard library. */
class ArrayBuffer {

  /** Uses the given size to resize internal storage, if necessary. */
  def sizeHint(size: Int): Unit

  /** Trims the ArrayBuffer to an appropriate size for the current number of elements (rounding up to the next natural size), which may replace the array by a shorter one. This allows releasing some unused memory. */
  def trimToSize(): Unit

  /** Note: This does not actually resize the internal representation. See clearAndShrink if you want to also resize internally */
  def clear(): Unit

  /** Clears this buffer and shrinks to @param size (rounding up to the next natural size). */
  def clearAndShrink(size: Int = ArrayBuffer.DefaultInitialSize): this.type

  /** Note: This does not actually resize the internal representation. See trimToSize if you want to also resize internally */
  def remove(@deprecatedName("n", "2.13.0") index: Int): A

  /** Note: This does not actually resize the internal representation. See trimToSize if you want to also resize internally */
  def remove(@deprecatedName("n", "2.13.0") index: Int, count: Int): Unit

  /** Sorts this ArrayBuffer in place according to an `Ordering`. */
  def sortInPlace()(implicit ord: Ordering[B]): this.type

}
