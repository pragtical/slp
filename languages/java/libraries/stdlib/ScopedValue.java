/**
 * A value that may be safely and efficiently shared to methods without using method parameters.
 */
public class ScopedValue {

  /**
   * Return a hash for this `ScopedValue`. Equal instances must have the same hash, but a matching hash alone does not establish equality.
   */
  public int hashCode();

  /**
   * Creates a new `Carrier` with a single mapping of a `ScopedValue` key to a value.
   * @param key the `ScopedValue` key
   * @param value the value, can be `null`
   * @return a new `Carrier` with a single mapping
   */
  public static Carrier where(ScopedValue<T> key, T value);

  /**
   * Creates a scoped value that is initially unbound for all threads.
   * @return a new `ScopedValue`
   */
  public static ScopedValue<T> newInstance();

  /**
   * Returns the value of the scoped value if bound in the current thread.
   * @throws NoSuchElementException if the scoped value is not bound
   */
  public T get();

  /**
   * Returns `true` if this scoped value is bound in the current thread.
   */
  public boolean isBound();

  /**
   * Returns the value of this scoped value if bound in the current thread, otherwise returns `other`.
   * @param other the value to return if not bound
   * @return the value of the scoped value if bound, otherwise `other`
   */
  public T orElse(T other);

  /**
   * Returns the value of this scoped value if bound in the current thread, otherwise throws an exception produced by the exception supplying function.
   * @param exceptionSupplier the supplying function that produces the exception to throw
   * @return the value of the scoped value if bound in the current thread
   * @throws X if the scoped value is not bound in the current thread
   */
  public T orElseThrow(Supplier<? extends X> exceptionSupplier);
}
