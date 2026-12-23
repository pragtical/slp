/**
 * Represent an optional value with `Some` or `None`. Use `getOrElse` for a default.
 */
class Option {
  /**
   * Check whether this option contains a value.
   */
  val isDefined: Boolean
  /**
   * Check for an empty sequence before reading a required first or last element.
   */
  val isEmpty: Boolean
  /**
   * Use the value when present and evaluate the fallback only when empty.
   */
  def getOrElse(default: => B): B
  /**
   * Apply the supplied transformation to each element in order. Use a filter to exclude
   * elements.
   */
  def map(f: A => B): Option<B>
  /**
   * Access the contained value. An empty `Option` throws, so prefer pattern matching for
   * optional input.
   */
  val get: A
}
