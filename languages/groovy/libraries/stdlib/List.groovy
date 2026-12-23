/**
 * Ordered sequence of values. Check for an empty list before taking its first element.
 */
class List {
  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  int size();
  /**
   * Execute an action on each element. Use `map` when the returned values are needed.
   */
  List each(Closure action);

  /**
   * Apply the closure to each item and return a new list. For example, `[1, 2].collect { it * 2 }` returns `[2, 4]`.
   */
  List collect(Closure transform);
  /**
   * Keep elements for which the predicate succeeds, preserving their relative order.
   */
  List findAll(Closure predicate);

  /**
   * Combine the supplied elements using a separator.
   */
  String join(String separator);
  /**
   * Read the endpoint without removing it. Handle an empty collection before requiring a
   * value.
   */
  Object first();
  /**
   * Read the endpoint without removing it. Handle an empty collection before requiring a
   * value.
   */
  Object last();
}
