/**
 * A lazy constant is a holder of content that can be initialized at most once.
 */
public interface LazyConstant extends Supplier {

  /**
   * Returns the initialized content of this constant, computing it if necessary.
   * @throws NoSuchElementException if this lazy constant is in an error state
   */
  public T get();

  /**
   * {@return `true` if this lazy constant is the same instance as the provided `obj`, otherwise `false`}
   */
  public boolean equals(Object obj);

  /**
   * {@return the `identity hash code` for this lazy constant}
   */
  public int hashCode();

  /**
   * Returns a string suitable for debugging.
   */
  public String toString();

  /**
   * {@return a new lazy constant whose content is to be computed later via the provided `computingFunction`}
   * @param computingFunction in the form of a `Supplier` to be used to initialize the constant
   * @throws NullPointerException if the provided `computingFunction` is `null`
   */
  public static LazyConstant<T> of(Supplier<? extends T> computingFunction);
}
