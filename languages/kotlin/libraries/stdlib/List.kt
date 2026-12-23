/**
 * Ordered sequence of values. Check for an empty list before taking its first element.
 */
class List : Iterable {
  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  val size: Int
  /**
   * Retrieve a value by key. Supply a fallback when missing keys are expected.
   */
  fun get(index: Int): T

  /**
   * Find the position of the first occurrence of a value.
   */
  fun indexOf(element: T): Int
  /**
   * Obtain a view from the inclusive start up to the exclusive end. Structural changes to
   * the backing list can invalidate it.
   */
  fun subList(fromIndex: Int, toIndex: Int): List<T>

  /**
   * Check whether the collection contains no elements.
   */
  fun isEmpty(): Boolean
}
