import java.util.function.IntSupplier;

/**
 * Represents a supplier of `int`-valued results.
 */
public interface IntSupplier {

  /**
   * Gets a result.
   * @return a result
   */
  public int getAsInt();
}
