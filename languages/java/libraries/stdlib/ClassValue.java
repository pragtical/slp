/**
 * Lazily associate a computed value with any `Class` object.
 */
public class ClassValue {

  /**
   * Returns the value associated to the given `Class`.
   * @param type the `Class` to retrieve the associated value for
   * @throws NullPointerException if the argument is `null`
   */
  public T get(Class<?> type);

  /**
   * Removes the associated value for the given `Class` and invalidates all out-of-date computations.
   * @param type the type whose class value must be removed
   * @throws NullPointerException if the argument is `null`
   */
  public void remove(Class<?> type);
}
