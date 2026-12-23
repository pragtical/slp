import java.util.function.Supplier;

/**
 * Represents a supplier of results.
 */
public interface Supplier {

  /**
   * Gets a result.
   * @return a result
   */
  public T get();
}
