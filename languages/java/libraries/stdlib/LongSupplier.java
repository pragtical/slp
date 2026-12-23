import java.util.function.LongSupplier;

/**
 * Represents a supplier of `long`-valued results.
 */
public interface LongSupplier {

  /**
   * Gets a result.
   * @return a result
   */
  public long getAsLong();
}
