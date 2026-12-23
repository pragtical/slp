import java.util.function.BooleanSupplier;

/**
 * Represents a supplier of `boolean`-valued results.
 */
public interface BooleanSupplier {

  /**
   * Gets a result.
   * @return a result
   */
  public boolean getAsBoolean();
}
