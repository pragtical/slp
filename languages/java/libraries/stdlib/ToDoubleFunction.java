import java.util.function.ToDoubleFunction;

/**
 * Represents a function that produces a double-valued result.
 */
public interface ToDoubleFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public double applyAsDouble(T value);
}
