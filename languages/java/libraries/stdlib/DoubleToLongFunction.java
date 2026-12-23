import java.util.function.DoubleToLongFunction;

/**
 * Represents a function that accepts a double-valued argument and produces a long-valued result.
 */
public interface DoubleToLongFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public long applyAsLong(double value);
}
