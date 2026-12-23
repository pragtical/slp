import java.util.function.ToIntFunction;

/**
 * Represents a function that produces an int-valued result.
 */
public interface ToIntFunction {

  /**
   * Applies this function to the given argument.
   * @param value the function argument
   * @return the function result
   */
  public int applyAsInt(T value);
}
