import java.util.function.IntToDoubleFunction;

/**
 * Represents a function that accepts an int-valued argument and produces a double-valued result.
 */
public interface IntToDoubleFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public double applyAsDouble(int value);
}
