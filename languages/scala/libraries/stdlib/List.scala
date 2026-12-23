/**
 * Ordered sequence of values. Check for an empty list before taking its first element.
 */
class List {
  /**
   * Read the first element of a nonempty sequence.
   */
  val head: A
  /**
   * Return the elements following the first. The input sequence must be nonempty.
   */
  val tail: List<A>
  /**
   * Return the first element when present, or an empty optional result otherwise.
   */
  val headOption: Option<A>
  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  val length: Int
  /**
   * Apply the supplied transformation to each element in order. Use a filter to exclude
   * elements.
   */
  def map(f: A => B): List<B>

  /**
   * Keep elements for which the predicate succeeds.
   */
  def filter(p: A => Boolean): List<A>
  /**
   * Return a sequence in the opposite traversal order.
   */
  val reverse: List<A>
  /**
   * Check for an empty sequence before reading a required first or last element.
   */
  val isEmpty: Boolean
  /**
   * Convert elements to strings and join them using the supplied separator.
   */
  def mkString(sep: String): String
  /**
   * Execute an action on each element. Use `map` when the returned values are needed.
   */
  def foreach(f: A => U): Unit
}
