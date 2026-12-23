import java.util.function.ToLongFunction;

/**
 * Represents a function that produces a long-valued result.
 */
public interface ToLongFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public long applyAsLong(T value);
}
