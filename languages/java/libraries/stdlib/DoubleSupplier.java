import java.util.function.DoubleSupplier;

/**
 * Represents a supplier of `double`-valued results.
 */
public interface DoubleSupplier {

  /**
   * Gets a result.
   * @return a result
   */
  public double getAsDouble();
}
