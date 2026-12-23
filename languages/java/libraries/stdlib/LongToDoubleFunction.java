import java.util.function.LongToDoubleFunction;

/**
 * Represents a function that accepts a long-valued argument and produces a double-valued result.
 */
public interface LongToDoubleFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public double applyAsDouble(long value);
}
