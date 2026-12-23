import java.util.function.DoubleFunction;

/**
 * Represents a function that accepts a double-valued argument and produces a result.
 */
public interface DoubleFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public R apply(double value);
}
