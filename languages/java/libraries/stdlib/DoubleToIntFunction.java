import java.util.function.DoubleToIntFunction;

/**
 * Represents a function that accepts a double-valued argument and produces an int-valued result.
 */
public interface DoubleToIntFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public int applyAsInt(double value);
}
