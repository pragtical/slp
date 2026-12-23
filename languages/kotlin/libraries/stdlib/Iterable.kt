/**
 * A sequence consumed by iteration. Convert to a list if several passes must share the
 * same results.
 */
class Iterable {
  /**
   * Apply the supplied transformation to each element in order. Use a filter to exclude
   * elements.
   */
  fun map(transform: (T) -> R): List<R>

  /**
   * Keep elements for which the predicate succeeds.
   */
  fun filter(predicate: (T) -> Boolean): List<T>
  /**
   * Execute an action on each element. Use `map` when the returned values are needed.
   */
  fun forEach(action: (T) -> Unit): Unit
  /**
   * Return the first element when present, or an empty optional result otherwise.
   */
  fun firstOrNull(): T?
  /**
   * Test a predicate across the collection, stopping as soon as the answer is known.
   */
  fun any(predicate: (T) -> Boolean): Boolean
  /**
   * Materialize a sequence into a list for indexed access and repeated traversal.
   */
  fun toList(): List<T>
  /**
   * Format each element and combine the results with a separator. For example,
   * `items.joinToString(", ")`.
   */
  fun joinToString(separator: CharSequence = ", "): String
}
